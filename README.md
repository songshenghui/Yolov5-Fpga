# YOLOv5 ONNX → TOP MLIR

本项目定义了自用的 MLIR TOP 方言，并通过 `model_transform.py` 将 YOLOv5 的 ONNX 计算图导入为 TOP MLIR。导入器会先运行 ONNX 形状推断，并将用到的权重等初始化器表示为函数参数。

## 转换模型

准备本地的 `yolov5s.onnx`，然后运行以下命令。导入结果默认写入 `mlir/model_imported.mlir`，也可以用 `-o` 指定输出文件。

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install onnx==1.23.2
python model_transform.py yolov5s.onnx
```

如需查看 ONNX 图的输入、输出和算子分布，可运行 `python inspect_onnx.py yolov5s.onnx`。

## 编译并校验 MLIR

需要 CMake 3.20+、Ninja、C++17 编译器，以及带 MLIR 的 LLVM 21。将 `MLIR_DIR` 指向包含 `MLIRConfig.cmake` 的目录。

```sh
cmake -S . -B build -G Ninja -DMLIR_DIR=/path/to/lib/cmake/mlir
cmake --build build
./build/top-opt mlir/model_imported.mlir -o /dev/null
```

## 生成融合后的 MLIR

运行 `fuse-silu` 将图中匹配的 `x * sigmoid(x)` 替换为 `top.SiLU`。

```sh
./build/top-opt mlir/model_imported.mlir \
  --pass-pipeline='builtin.module(func.func(fuse-silu))' \
  -o mlir/model_fused_silu.mlir
```

各阶段的模型 IR 放在 `mlir/` 下。`*_imported.mlir` 是本地导入产物，Git 会忽略这类文件。融合结果的文件名标明已执行的融合步骤，便于保留并比较不同阶段。
