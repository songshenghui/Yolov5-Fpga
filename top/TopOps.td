include "TopDialect.td"

def Top_ConvOp : Op<Top_Dialect, "Conv"> {
  let summary = "2D convolution";

  let arguments = (ins
    AnyRankedTensor:$input,
    AnyRankedTensor:$weight,
    Optional<AnyRankedTensor>:$bias,
    DenseI64ArrayAttr:$kernel_shape,
    DenseI64ArrayAttr:$strides,
    DenseI64ArrayAttr:$pads,
    DenseI64ArrayAttr:$dilations,
    I64Attr:$group
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_SiLUOp : Op<Top_Dialect, "SiLU"> {
  let summary = "Elementwise SiLU: x * sigmoid(x)";

  let arguments = (ins AnyRankedTensor:$input);
  let results = (outs AnyRankedTensor:$output);
}

def Top_SigmoidOp : Op<Top_Dialect, "Sigmoid"> {
  let summary = "Elementwise sigmoid";

  let arguments = (ins AnyRankedTensor:$input);
  let results = (outs AnyRankedTensor:$output);
}

def Top_MulOp : Op<Top_Dialect, "Mul"> {
  let summary = "Elementwise multiplication";

  let arguments = (ins AnyRankedTensor:$lhs, AnyRankedTensor:$rhs);
  let results = (outs AnyRankedTensor:$output);
}

def Top_AddOp : Op<Top_Dialect, "Add"> {
  let summary = "Elementwise addition";

  let arguments = (ins AnyRankedTensor:$lhs, AnyRankedTensor:$rhs);
  let results = (outs AnyRankedTensor:$output);
}


def Top_ConcatOp : Op<Top_Dialect, "Concat"> {
  let summary = "Concatenate tensors along one axis";

  let arguments = (ins Variadic<AnyRankedTensor>:$inputs, I64Attr:$axis);
  let results = (outs AnyRankedTensor:$output);
}

def Top_ResizeOp : Op<Top_Dialect, "Resize"> {
  let summary = "NCHW nearest-neighbor upsampling with asymmetric coordinates and floor rounding";

  let arguments = (ins
    AnyRankedTensor:$input,
    DenseI64ArrayAttr:$scales
  );

  let results = (outs AnyRankedTensor:$output);
}

def Top_MaxPoolOp : Op<Top_Dialect, "MaxPool"> {
  let summary = "2D max pooling";

  let arguments = (ins
    AnyRankedTensor:$input,
    DenseI64ArrayAttr:$kernel_shape,
    DenseI64ArrayAttr:$pads,
    DenseI64ArrayAttr:$strides,
    I64Attr:$ceil_mode
  );

  let results = (outs AnyRankedTensor:$output);
}

def Top_ShapeOp : Op<Top_Dialect, "Shape"> {
  let summary = "Return the input tensor dimensions";

  let arguments = (ins AnyRankedTensor:$input);
  let results = (outs AnyRankedTensor:$output);
}

def Top_GatherOp: Op<Top_Dialect,"Gather">{
  let summary = "Gather tensor values along an axis";
    let arguments = (ins
    AnyRankedTensor:$data,
    AnyRankedTensor:$indices,
    I64Attr:$axis
  );

  let results = (outs AnyRankedTensor:$output);
}

def Top_UnsqueezeOp : Op<Top_Dialect, "Unsqueeze"> {
  let summary = "Insert unit dimensions into a tensor";
  let arguments = (ins AnyRankedTensor:$input, DenseI64ArrayAttr:$axes);
  let results = (outs AnyRankedTensor:$output);
}

def Top_ReshapeOp : Op<Top_Dialect, "Reshape"> {
  let summary = "Reshape a tensor using a shape vector";

  let arguments = (ins
    AnyRankedTensor:$data,
    AnyRankedTensor:$shape,
    I64Attr:$allowzero
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_TransposeOp : Op<Top_Dialect, "Transpose"> {
  let summary = "Permute the axes of a tensor";

  let arguments = (ins
    AnyRankedTensor:$input,
    DenseI64ArrayAttr:$perm
  );

  let results = (outs AnyRankedTensor:$output);
}

def Top_RangeOp : Op<Top_Dialect, "Range"> {
  let summary = "Generate a one-dimensional sequence";

  let arguments = (ins
    AnyRankedTensor:$start,
    AnyRankedTensor:$limit,
    AnyRankedTensor:$delta
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_ExpandOp : Op<Top_Dialect, "Expand"> {
  let summary = "Broadcast a tensor using a shape vector";

  let arguments = (ins
    AnyRankedTensor:$data,
    AnyRankedTensor:$shape
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_ConstantOfShapeOp : Op<Top_Dialect, "ConstantOfShape"> {
  let summary = "Fill a tensor of the given shape with an i64 value";

  let arguments = (ins
    AnyRankedTensor:$shape,
    I64Attr:$value
  );

  let results = (outs AnyRankedTensor:$output);
}

def Top_EqualOp : Op<Top_Dialect, "Equal"> {
  let summary = "Compare two tensors elementwise";

  let arguments = (ins
    AnyRankedTensor:$lhs,
    AnyRankedTensor:$rhs
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_WhereOp : Op<Top_Dialect, "Where"> {
  let summary = "Select values using a boolean condition";

  let arguments = (ins
    AnyRankedTensor:$condition,
    AnyRankedTensor:$true_value,
    AnyRankedTensor:$false_value
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_CastOp : Op<Top_Dialect, "Cast"> {
  let summary = "Convert the element type of a tensor";

  let arguments = (ins AnyRankedTensor:$input);
  let results = (outs AnyRankedTensor:$output);
}


def Top_SliceOp : Op<Top_Dialect, "Slice"> {
  let summary = "Extract a slice from a tensor";

  let arguments = (ins
    AnyRankedTensor:$data,
    AnyRankedTensor:$starts,
    AnyRankedTensor:$ends,
    AnyRankedTensor:$axes,
    AnyRankedTensor:$steps
  );

  let results = (outs AnyRankedTensor:$output);
}



def Top_SubOp : Op<Top_Dialect, "Sub"> {
  let summary = "Subtract two tensors elementwise";
  let arguments = (ins AnyRankedTensor:$lhs, AnyRankedTensor:$rhs);
  let results = (outs AnyRankedTensor:$output);
}

def Top_PowOp : Op<Top_Dialect, "Pow"> {
  let summary = "Raise each base element to the corresponding exponent";

  let arguments = (ins
    AnyRankedTensor:$base,
    AnyRankedTensor:$exponent
  );

  let results = (outs AnyRankedTensor:$output);
}


def Top_ConvSiLUOp : Op<Top_Dialect, "ConvSiLU"> {
  let summary = "Convolution followed by SiLU";

  let arguments = Top_ConvOp.arguments;
  let results = Top_SiLUOp.results;
}

def Top_ConvSiLUAddOp : Op<Top_Dialect, "ConvSiLUAdd"> {
  let summary = "Convolution, SiLU, and residual addition";
  let arguments = !con(
    (ins AnyRankedTensor:$skip, BoolAttr:$activation_is_lhs),
    Top_ConvOp.arguments
  );
  let results = Top_AddOp.results;
}
