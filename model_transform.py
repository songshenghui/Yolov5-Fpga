"""Import a YOLOv5 ONNX graph into the TOP MLIR dialect."""

import argparse
from dataclasses import dataclass
from pathlib import Path

import onnx

from onnx import TensorProto, helper, numpy_helper



def tensor_type(shape):
    dimensions = "x".join(str(dim) for dim in shape)
    return f"tensor<{dimensions + 'x' if dimensions else ''}f32>"


def emit_conv(conv, operands, result):
    if len(operands) not in (2, 3):
        raise ValueError("Conv 需要输入、权重和可选偏置")
    image, weight = operands[:2]
    bias = operands[2] if len(operands) == 3 else None
    image_shape = image.shape

    if image.elem_type != TensorProto.FLOAT or weight.elem_type != TensorProto.FLOAT:
        raise ValueError("此版本支持 f32 输入和权重")
    if len(image_shape) != 4 or len(weight.shape) != 4:
        raise ValueError("此版本支持 4D NCHW 输入和 4D 卷积权重")

    output_channels, _, kernel_h, kernel_w = weight.shape
    attrs = {attr.name: helper.get_attribute_value(attr) for attr in conv.attribute}
    if attrs.get("auto_pad", b"NOTSET") != b"NOTSET":
        raise ValueError("此版本支持显式 pads，要求 auto_pad 为 NOTSET")

    kernel = attrs.get("kernel_shape", [kernel_h, kernel_w])
    strides = attrs.get("strides", [1, 1])
    pads = attrs.get("pads", [0, 0, 0, 0])
    dilations = attrs.get("dilations", [1, 1])
    group = attrs.get("group", 1)

    # ONNX pads 顺序为 top, left, bottom, right。
    output_shape = [image_shape[0], output_channels]
    for axis, size in enumerate(image_shape[2:]):
        if size == "?":
            output_shape.append("?")
            continue
        effective_kernel = dilations[axis] * (kernel[axis] - 1) + 1
        padded_size = size + pads[axis] + pads[axis + 2]
        output_shape.append((padded_size - effective_kernel) // strides[axis] + 1)

    if bias is not None:
        if bias.elem_type != TensorProto.FLOAT or list(bias.shape) != [output_channels]:
            raise ValueError("偏置必须是长度等于输出通道数的 f32 张量")

    arrays = {
        "kernel_shape": kernel,
        "strides": strides,
        "pads": pads,
        "dilations": dilations,
    }
    properties = [
        f"{name} = array<i64: {', '.join(map(str, values))}>"
        for name, values in arrays.items()
    ]
    properties.append(f"group = {group} : i64")

    names = ", ".join(value.ssa for value in operands)
    types = ", ".join(value.mlir_type for value in operands)
    output = Value(result, output_shape, TensorProto.FLOAT)
    property_text = ", ".join(properties)
    operation = (
        f'    {result} = "top.Conv"({names}) <{{{property_text}}}>'
        f" : ({types}) -> {output.mlir_type}"
    )
    return operation, output

def emit_sigmoid(node, operands, result):
    if len(operands) != 1:
        raise ValueError(f"{node.name}: Sigmoid 需要一个输入")

    source = operands[0]
    output = Value(result, source.shape, source.elem_type)
    operation = (
        f'    {result} = "top.Sigmoid"({source.ssa})'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_mul(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Mul 需要两个输入")

    lhs, rhs = operands
    if lhs.elem_type != rhs.elem_type:
        raise ValueError(
            f"{node.name}: Mul 输入元素类型不同 "
            f"({lhs.elem_type} 和 {rhs.elem_type})"
        )

    output_shape = broadcast_shape(node, lhs, rhs)
    output = Value(result, output_shape, lhs.elem_type)

    operation = (
        f'    {result} = "top.Mul"({lhs.ssa}, {rhs.ssa})'
        f" : ({lhs.mlir_type}, {rhs.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_add(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Add 需要两个输入")

    lhs, rhs = operands
    if lhs.shape != rhs.shape or lhs.elem_type != rhs.elem_type:
        raise ValueError(f"{node.name}: 当前 Add 仅支持形状和元素类型相同的输入")

    output = Value(result, lhs.shape, lhs.elem_type)
    operation = (
        f'    {result} = "top.Add"({lhs.ssa}, {rhs.ssa})'
        f" : ({lhs.mlir_type}, {rhs.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_concat(node, operands, result):
    if not operands:
        raise ValueError(f"{node.name}: Concat 至少需要一个输入")

    first = operands[0]
    rank = len(first.shape)
    attrs = {attr.name: helper.get_attribute_value(attr) for attr in node.attribute}
    axis = attrs["axis"]

    if not -rank <= axis < rank:
        raise ValueError(f"{node.name}: axis={axis} 超出张量的维度范围")
    axis %= rank

    for operand in operands:
        if len(operand.shape) != rank or operand.elem_type != first.elem_type:
            raise ValueError(f"{node.name}: Concat 输入的秩和元素类型必须一致")

    output_shape = []
    for dim in range(rank):
        sizes = [operand.shape[dim] for operand in operands]
        if dim == axis:
            output_shape.append("?" if "?" in sizes else sum(sizes))
        else:
            known_sizes = {size for size in sizes if size != "?"}
            if len(known_sizes) > 1:
                raise ValueError(f"{node.name}: 非拼接维度 {dim} 的大小不一致")
            output_shape.append(next(iter(known_sizes), "?"))

    output = Value(result, output_shape, first.elem_type)
    names = ", ".join(operand.ssa for operand in operands)
    types = ", ".join(operand.mlir_type for operand in operands)
    operation = (
        f'    {result} = "top.Concat"({names}) <{{axis = {axis} : i64}}>'
        f" : ({types}) -> {output.mlir_type}"
    )
    return operation, output

def emit_maxpool(node, operands, result):
    if len(operands) != 1 or len(operands[0].shape) != 4:
        raise ValueError(f"{node.name}: MaxPool 需要一个 NCHW 输入")

    source = operands[0]
    attrs = {attr.name: helper.get_attribute_value(attr)
             for attr in node.attribute}

    kernel = attrs["kernel_shape"]
    pads = attrs.get("pads", [0, 0, 0, 0])
    strides = attrs.get("strides", [1, 1])
    ceil_mode = attrs.get("ceil_mode", 0)

    if (ceil_mode != 0
            or list(attrs.get("dilations", [1, 1])) != [1, 1]
            or attrs.get("auto_pad", b"NOTSET") != b"NOTSET"):
        raise ValueError(f"{node.name}: 当前 MaxPool 不支持这组池化属性")

    # 保留批大小 N 和通道数 C，然后依次计算 H 和 W。
    output_shape = list(source.shape[:2])
    for axis, size in enumerate(source.shape[2:]):
        if size == "?":
            output_shape.append("?")
            continue

        padded_size = size + pads[axis] + pads[axis + 2]
        output_shape.append((padded_size - kernel[axis]) // strides[axis] + 1)

    output = Value(result, output_shape, source.elem_type)
    arrays = {"kernel_shape": kernel, "pads": pads, "strides": strides}
    properties = [
        f"{name} = array<i64: {', '.join(map(str, values))}>"
        for name, values in arrays.items()
    ]
    properties.append(f"ceil_mode = {ceil_mode} : i64")
    property_text = ", ".join(properties)

    operation = (
        f'    {result} = "top.MaxPool"({source.ssa}) <{{{property_text}}}>'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_shape(node, operands, result):
    if len(operands) != 1 or node.attribute:
        raise ValueError(f"{node.name}: 当前 Shape 只支持读取单个输入的全部维度")

    source = operands[0]
    rank = len(source.shape)
    output = Value(result, [rank], TensorProto.INT64)

    operation = (
        f'    {result} = "top.Shape"({source.ssa})'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_resize(node, operands, result, initializers):
    if (len(node.input) not in (3, 4)
            or node.input[1]
            or (len(node.input) == 4 and node.input[3])):
        raise ValueError(f"{node.name}: 当前 Resize 仅支持 scales 输入")

    scale_tensor = initializers.get(node.input[2])
    if scale_tensor is None:
        raise ValueError(f"{node.name}: scales 必须来自 initializer")

    scales = numpy_helper.to_array(scale_tensor)
    if scales.shape != (4,) or scales.tolist() != [1, 1, 2, 2]:
        raise ValueError(f"{node.name}: 当前 Resize 仅支持倍率 [1, 1, 2, 2]")

    attrs = {attr.name: helper.get_attribute_value(attr)
             for attr in node.attribute}
    if (attrs.get("mode", b"nearest") != b"nearest"
            or attrs.get("coordinate_transformation_mode") != b"asymmetric"
            or attrs.get("nearest_mode") != b"floor"
            or "axes" in attrs):
        raise ValueError(f"{node.name}: 当前 Resize 仅支持全部轴上的 nearest/asymmetric/floor")

    if len(operands) != 1 or len(operands[0].shape) != 4:
        raise ValueError(f"{node.name}: Resize 需要一个 NCHW 特征图")

    source = operands[0]
    factors = [int(scale) for scale in scales]
    output_shape = [
        "?" if size == "?" else size * factor
        for size, factor in zip(source.shape, factors)
    ]
    output = Value(result, output_shape, source.elem_type)
    scale_text = ", ".join(map(str, factors))

    operation = (
        f'    {result} = "top.Resize"({source.ssa}) '
        f'<{{scales = array<i64: {scale_text}>}}>'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output
def emit_gather(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Gather 需要 data 和 indices 两个输入")

    data, indices = operands
    if indices.elem_type not in (TensorProto.INT32, TensorProto.INT64):
        raise ValueError(f"{node.name}: Gather 的索引必须是 int32 或 int64")

    attrs = {
        attr.name: helper.get_attribute_value(attr)
        for attr in node.attribute
    }
    axis = attrs.get("axis", 0)
    rank = len(data.shape)

    if not -rank <= axis < rank:
        raise ValueError(f"{node.name}: axis={axis} 超出输入维度范围")
    axis %= rank

    # 用索引张量的形状替换 data 中被选取的那一维。
    output_shape = data.shape[:axis] + indices.shape + data.shape[axis + 1:]
    output = Value(result, output_shape, data.elem_type)

    operation = (
        f'    {result} = "top.Gather"({data.ssa}, {indices.ssa}) '
        f'<{{axis = {axis} : i64}}>'
        f" : ({data.mlir_type}, {indices.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_unsqueeze(node, operands, result, initializers):
    if len(node.input) != 2 or len(operands) != 1:
        raise ValueError(f"{node.name}: Unsqueeze 需要 data 和 axes")

    axes_name = node.input[1]
    axes_tensor = initializers.get(axes_name)
    if axes_tensor is None:
        raise ValueError(f"{node.name}: axes 张量 {axes_name!r} 不在 initializer 中")

    axes_array = numpy_helper.to_array(axes_tensor)
    if axes_array.ndim != 1 or axes_tensor.data_type != TensorProto.INT64:
        raise ValueError(f"{node.name}: axes 必须是一维 int64 张量")

    source = operands[0]
    raw_axes = axes_array.tolist()
    output_rank = len(source.shape) + len(raw_axes)

    if any(not -output_rank <= axis < output_rank for axis in raw_axes):
        raise ValueError(f"{node.name}: axes 超出输出维度范围")

    axes = sorted(axis % output_rank for axis in raw_axes)
    if len(set(axes)) != len(axes):
        raise ValueError(f"{node.name}: axes 中有重复位置")

    output_shape = list(source.shape)
    for axis in axes:
        output_shape.insert(axis, 1)

    output = Value(result, output_shape, source.elem_type)
    axes_text = ", ".join(map(str, axes))
    axes_attr = f"array<i64: {axes_text}>" if axes else "array<i64>"

    operation = (
        f'    {result} = "top.Unsqueeze"({source.ssa}) '
        f'<{{axes = {axes_attr}}}>'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output


def emit_reshape(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Reshape 需要 data 和 shape 两个输入")

    data, shape = operands
    if shape.elem_type != TensorProto.INT64 or len(shape.shape) != 1:
        raise ValueError(f"{node.name}: shape 必须是一维 int64 张量")

    output_rank = shape.shape[0]
    if output_rank == "?":
        raise ValueError(f"{node.name}: 当前导入器需要已知 shape 向量的长度")

    attrs = {
        attr.name: helper.get_attribute_value(attr)
        for attr in node.attribute
    }
    allowzero = attrs.get("allowzero", 0)
    if allowzero not in (0, 1):
        raise ValueError(f"{node.name}: allowzero 必须是 0 或 1")

    output = Value(result, ["?"] * output_rank, data.elem_type)
    operation = (
        f'    {result} = "top.Reshape"({data.ssa}, {shape.ssa}) '
        f'<{{allowzero = {allowzero} : i64}}>'
        f" : ({data.mlir_type}, {shape.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_transpose(node, operands, result):
    if len(operands) != 1:
        raise ValueError(f"{node.name}: Transpose 需要一个输入")

    source = operands[0]
    rank = len(source.shape)
    attrs = {
        attr.name: helper.get_attribute_value(attr)
        for attr in node.attribute
    }

    # ONNX 省略 perm 时，默认反转所有轴。
    perm = list(attrs.get("perm", range(rank - 1, -1, -1)))
    if sorted(perm) != list(range(rank)):
        raise ValueError(f"{node.name}: perm={perm} 不是 {rank} 维张量的合法排列")

    output_shape = [source.shape[axis] for axis in perm]
    output = Value(result, output_shape, source.elem_type)

    perm_text = ", ".join(map(str, perm))
    perm_attr = f"array<i64: {perm_text}>" if perm else "array<i64>"
    operation = (
        f'    {result} = "top.Transpose"({source.ssa}) '
        f'<{{perm = {perm_attr}}}>'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_range(node, operands, result):
    if len(operands) != 3:
        raise ValueError(f"{node.name}: Range 需要 start、limit、delta 三个输入")

    start, limit, delta = operands
    if any(len(value.shape) != 0 for value in operands):
        raise ValueError(f"{node.name}: Range 的三个输入必须是标量张量")

    if start.elem_type != limit.elem_type or start.elem_type != delta.elem_type:
        raise ValueError(f"{node.name}: Range 的三个输入必须使用相同的元素类型")

    output = Value(result, ["?"], start.elem_type)
    operation = (
        f'    {result} = "top.Range"({start.ssa}, {limit.ssa}, {delta.ssa})'
        f" : ({start.mlir_type}, {limit.mlir_type}, {delta.mlir_type})"
        f" -> {output.mlir_type}"
    )
    return operation, output

def emit_expand(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Expand 需要 data 和 shape 两个输入")

    data, shape = operands
    if shape.elem_type != TensorProto.INT64 or len(shape.shape) != 1:
        raise ValueError(f"{node.name}: shape 必须是一维 int64 张量")

    target_rank = shape.shape[0]
    if target_rank == "?":
        raise ValueError(f"{node.name}: 当前导入器需要已知 shape 向量的长度")

    output_rank = max(len(data.shape), target_rank)
    output = Value(result, ["?"] * output_rank, data.elem_type)

    operation = (
        f'    {result} = "top.Expand"({data.ssa}, {shape.ssa})'
        f" : ({data.mlir_type}, {shape.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_constant_of_shape(node, operands, result):
    if len(operands) != 1:
        raise ValueError(f"{node.name}: ConstantOfShape 需要一个 shape 输入")

    shape = operands[0]
    if shape.elem_type != TensorProto.INT64 or len(shape.shape) != 1:
        raise ValueError(f"{node.name}: shape 必须是一维 int64 张量")

    output_rank = shape.shape[0]
    if output_rank == "?":
        raise ValueError(f"{node.name}: 当前导入器需要已知 shape 向量的长度")

    attrs = {
        attr.name: helper.get_attribute_value(attr)
        for attr in node.attribute
    }
    value_tensor = attrs.get("value")
    if value_tensor is None or value_tensor.data_type != TensorProto.INT64:
        raise ValueError(f"{node.name}: 当前仅支持显式的 int64 填充值")

    fill = numpy_helper.to_array(value_tensor)
    if fill.size != 1:
        raise ValueError(f"{node.name}: value 必须只包含一个元素")

    fill_value = int(fill.item())
    output = Value(result, ["?"] * output_rank, TensorProto.INT64)

    operation = (
        f'    {result} = "top.ConstantOfShape"({shape.ssa}) '
        f'<{{value = {fill_value} : i64}}>'
        f" : ({shape.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_equal(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Equal 需要两个输入")

    lhs, rhs = operands
    if lhs.elem_type != rhs.elem_type:
        raise ValueError(f"{node.name}: Equal 的两个输入必须使用相同的元素类型")

    output = Value(result, broadcast_shape(node, lhs, rhs), TensorProto.BOOL)
    operation = (
        f'    {result} = "top.Equal"({lhs.ssa}, {rhs.ssa})'
        f" : ({lhs.mlir_type}, {rhs.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_where(node, operands, result, inferred_output=None):
    if len(operands) != 3:
        raise ValueError(f"{node.name}: Where 需要 condition、X、Y 三个输入")

    condition, true_value, false_value = operands

    if condition.elem_type != TensorProto.BOOL:
        raise ValueError(f"{node.name}: Where 的条件必须是布尔张量")

    if true_value.elem_type != false_value.elem_type:
        raise ValueError(f"{node.name}: Where 的 X 和 Y 必须使用相同的元素类型")

    element_type = true_value.elem_type
    candidate_shape = broadcast_shape(node, true_value, false_value)
    candidate = Value(result, candidate_shape, element_type)
    output_shape = broadcast_shape(node, candidate, condition)

    if inferred_output is not None:
        inferred_type = inferred_output.type.tensor_type
        if inferred_type.HasField("shape"):
            inferred_dims = inferred_type.shape.dim
            if len(inferred_dims) == len(output_shape):
                output_shape = [
                    dim.dim_value
                    if size == "?" and dim.HasField("dim_value")
                    else size
                    for size, dim in zip(output_shape, inferred_dims)
                ]

    output = Value(result, output_shape, element_type)

    operation = (
        f'    {result} = "top.Where"'
        f"({condition.ssa}, {true_value.ssa}, {false_value.ssa})"
        f" : ({condition.mlir_type}, {true_value.mlir_type}, {false_value.mlir_type})"
        f" -> {output.mlir_type}"
    )
    return operation, output


def emit_cast(node, operands, result):
    if len(operands) != 1:
        raise ValueError(f"{node.name}: Cast 需要一个输入")

    attrs = {
        attr.name: helper.get_attribute_value(attr)
        for attr in node.attribute
    }
    if "to" not in attrs:
        raise ValueError(f"{node.name}: Cast 缺少 to 属性")

    source = operands[0]
    output = Value(result, list(source.shape), attrs["to"])

    operation = (
        f'    {result} = "top.Cast"({source.ssa})'
        f" : ({source.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

def emit_slice(node, operands, result):
    if len(node.input) != 5 or not all(node.input) or len(operands) != 5:
        raise ValueError(f"{node.name}: 当前 Slice 需要五个输入")

    data, starts, ends, axes, steps = operands
    for index in (starts, ends, axes, steps):
        if len(index.shape) != 1 or index.elem_type not in (
            TensorProto.INT32, TensorProto.INT64
        ):
            raise ValueError(f"{node.name}: Slice 的索引输入必须是一维整数张量")

    # Slice 保留输入的维数，各维大小由实际切片参数决定。
    output = Value(result, ["?"] * len(data.shape), data.elem_type)

    names = ", ".join(value.ssa for value in operands)
    types = ", ".join(value.mlir_type for value in operands)
    operation = (
        f'    {result} = "top.Slice"({names})'
        f" : ({types}) -> {output.mlir_type}"
    )
    return operation, output

def emit_sub(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Sub 需要两个输入")

    lhs, rhs = operands
    if lhs.elem_type != rhs.elem_type:
        raise ValueError(f"{node.name}: Sub 的两个输入必须使用相同的元素类型")

    output_shape = broadcast_shape(node, lhs, rhs)
    output = Value(result, output_shape, lhs.elem_type)
    operation = (
        f'    {result} = "top.Sub"({lhs.ssa}, {rhs.ssa})'
        f" : ({lhs.mlir_type}, {rhs.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output
def emit_pow(node, operands, result):
    if len(operands) != 2:
        raise ValueError(f"{node.name}: Pow 需要底数和指数两个输入")

    base, exponent = operands
    output_shape = broadcast_shape(node, base, exponent)
    output = Value(result, output_shape, base.elem_type)

    operation = (
        f'    {result} = "top.Pow"({base.ssa}, {exponent.ssa})'
        f" : ({base.mlir_type}, {exponent.mlir_type}) -> {output.mlir_type}"
    )
    return operation, output

@dataclass
class Value:
    ssa: str
    shape: list
    elem_type: int

    @property
    def mlir_type(self):
        element_types = {
            TensorProto.FLOAT: "f32",
            TensorProto.INT64: "i64",
            TensorProto.BOOL: "i1",
        }
        element_type = element_types.get(self.elem_type)
        if element_type is None:
            raise ValueError(f"当前导入器不支持 ONNX 元素类型 {self.elem_type}")

        dimensions = "".join(f"{dim}x" for dim in self.shape)
        return f"tensor<{dimensions}{element_type}>"

def broadcast_shape(node, lhs, rhs):
    rank = max(len(lhs.shape), len(rhs.shape))
    lhs_shape = [1] * (rank - len(lhs.shape)) + list(lhs.shape)
    rhs_shape = [1] * (rank - len(rhs.shape)) + list(rhs.shape)

    output_shape = []
    for lhs_dim, rhs_dim in zip(lhs_shape, rhs_shape):
        if lhs_dim == rhs_dim or rhs_dim == 1:
            output_shape.append(lhs_dim)
        elif lhs_dim == 1 or lhs_dim == "?":
            output_shape.append(rhs_dim)
        elif rhs_dim == "?":
            output_shape.append(lhs_dim)
        else:
            raise ValueError(
                f"{node.name}: 无法广播 {lhs.shape} 和 {rhs.shape}"
            )
    return output_shape


def import_graph(graph):
    emitters = {
        "Conv": emit_conv,
        "Sigmoid": emit_sigmoid,
        "Mul": emit_mul,
        "Add": emit_add,
        "Concat": emit_concat,
        "MaxPool":emit_maxpool,
        "Resize": emit_resize,
        "Shape": emit_shape,
        "Gather": emit_gather,
        "Reshape": emit_reshape,
        "Transpose": emit_transpose,
        "Range": emit_range,
        "Expand": emit_expand,
        "ConstantOfShape": emit_constant_of_shape,
        "Equal": emit_equal,
        "Cast": emit_cast,
        "Slice": emit_slice,
        "Sub": emit_sub,
        "Pow": emit_pow,
        }
    initializers = {tensor.name: tensor for tensor in graph.initializer}
    values = {}
    arguments = []
    operations = []
    value_info = {value.name: value for value in graph.value_info}
    emitters["Where"] = lambda node, operands, result: emit_where(node, operands, result, value_info.get(node.output[0]))
    emitters["Resize"] = lambda node, operands, result: emit_resize(node, operands, result, initializers)
    emitters["Unsqueeze"] = lambda node, operands, result: emit_unsqueeze(node, operands, result, initializers)
    for graph_input in graph.input:
        if graph_input.name in initializers:
            continue
        tensor = graph_input.type.tensor_type
        if not tensor.HasField("shape"):
            raise ValueError(f"输入缺少形状信息: {graph_input.name}")
        shape = [
            dim.dim_value if dim.HasField("dim_value") else "?"
            for dim in tensor.shape.dim
        ]
        value = Value(f"%arg{len(arguments)}", shape, tensor.elem_type)
        arguments.append(value)
        values[graph_input.name] = value

    for index, node in enumerate(graph.node):
        label = f"#{index} {node.name or '(无名称)'} ({node.op_type})"
        emitter = emitters.get(node.op_type) if node.domain in ("", "ai.onnx") else None
        if emitter is None:
            raise ValueError(f"首次遇到未支持的算子: {label}")

        operands = []
        input_names = (node.input[:1] if node.op_type in ("Resize", "Unsqueeze")else node.input)
        for name in input_names:
            if not name:  # Conv 的尾部可选偏置可以用空字符串省略。
                continue
            if name not in values and name in initializers:
                tensor = initializers[name]
                value = Value(f"%arg{len(arguments)}", list(tensor.dims), tensor.data_type)
                arguments.append(value)
                values[name] = value
            if name not in values:
                raise ValueError(f"{label} 的输入尚未定义: {name}")
            operands.append(values[name])

        if len(node.output) != 1 or not node.output[0]:
            raise ValueError(f"{label} 当前仅支持单输出节点")
        op, result = emitter(node, operands, f"%v{index}")
        operations.append(op)
        values[node.output[0]] = result
        print(f"已导入 {label} | {node.output[0]} -> {result.ssa}", flush=True)

    outputs = [values[output.name] for output in graph.output]
    arg_text = ", ".join(f"{value.ssa}: {value.mlir_type}" for value in arguments)
    output_types = ", ".join(value.mlir_type for value in outputs)
    return_values = ", ".join(value.ssa for value in outputs)
    signature = output_types if len(outputs) == 1 else f"({output_types})"
    body = "\n".join(operations)
    return f"""module {{
  func.func @main({arg_text}) -> {signature} {{
{body}
    return {return_values} : {output_types}
  }}
}}
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", type=Path)
    default_output = Path("mlir/model_imported.mlir")
    parser.add_argument("-o", "--output", type=Path, help=f"输出路径（默认：{default_output}）")
    args = parser.parse_args()
    model = onnx.load(args.model, load_external_data=False)
    model = onnx.shape_inference.infer_shapes(model)
    try:
        mlir_text = import_graph(model.graph)
    except ValueError as error:
        parser.error(str(error))
    output = args.output
    if output is None:
        output = default_output
        output.parent.mkdir(exist_ok=True)
    output.write_text(mlir_text, encoding="utf-8")
    print(f"已生成 {output}")


if __name__ == "__main__":
    main()
