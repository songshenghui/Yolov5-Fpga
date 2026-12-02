module {
  func.func @main(%arg0: tensor<?x3x?x?xf32>, %arg1: tensor<32x3x6x6xf32>, %arg2: tensor<32xf32>, %arg3: tensor<64x32x3x3xf32>, %arg4: tensor<64xf32>, %arg5: tensor<32x64x1x1xf32>, %arg6: tensor<32xf32>, %arg7: tensor<32x32x1x1xf32>, %arg8: tensor<32xf32>, %arg9: tensor<32x32x3x3xf32>, %arg10: tensor<32xf32>, %arg11: tensor<32x64x1x1xf32>, %arg12: tensor<32xf32>, %arg13: tensor<64x64x1x1xf32>, %arg14: tensor<64xf32>, %arg15: tensor<128x64x3x3xf32>, %arg16: tensor<128xf32>, %arg17: tensor<64x128x1x1xf32>, %arg18: tensor<64xf32>, %arg19: tensor<64x64x1x1xf32>, %arg20: tensor<64xf32>, %arg21: tensor<64x64x3x3xf32>, %arg22: tensor<64xf32>, %arg23: tensor<64x64x1x1xf32>, %arg24: tensor<64xf32>, %arg25: tensor<64x64x3x3xf32>, %arg26: tensor<64xf32>, %arg27: tensor<64x128x1x1xf32>, %arg28: tensor<64xf32>, %arg29: tensor<128x128x1x1xf32>, %arg30: tensor<128xf32>, %arg31: tensor<256x128x3x3xf32>, %arg32: tensor<256xf32>, %arg33: tensor<128x256x1x1xf32>, %arg34: tensor<128xf32>, %arg35: tensor<128x128x1x1xf32>, %arg36: tensor<128xf32>, %arg37: tensor<128x128x3x3xf32>, %arg38: tensor<128xf32>, %arg39: tensor<128x128x1x1xf32>, %arg40: tensor<128xf32>, %arg41: tensor<128x128x3x3xf32>, %arg42: tensor<128xf32>, %arg43: tensor<128x128x1x1xf32>, %arg44: tensor<128xf32>, %arg45: tensor<128x128x3x3xf32>, %arg46: tensor<128xf32>, %arg47: tensor<128x256x1x1xf32>, %arg48: tensor<128xf32>, %arg49: tensor<256x256x1x1xf32>, %arg50: tensor<256xf32>, %arg51: tensor<512x256x3x3xf32>, %arg52: tensor<512xf32>, %arg53: tensor<256x512x1x1xf32>, %arg54: tensor<256xf32>, %arg55: tensor<256x256x1x1xf32>, %arg56: tensor<256xf32>, %arg57: tensor<256x256x3x3xf32>, %arg58: tensor<256xf32>, %arg59: tensor<256x512x1x1xf32>, %arg60: tensor<256xf32>, %arg61: tensor<512x512x1x1xf32>, %arg62: tensor<512xf32>, %arg63: tensor<256x512x1x1xf32>, %arg64: tensor<256xf32>, %arg65: tensor<512x1024x1x1xf32>, %arg66: tensor<512xf32>, %arg67: tensor<256x512x1x1xf32>, %arg68: tensor<256xf32>, %arg69: tensor<128x512x1x1xf32>, %arg70: tensor<128xf32>, %arg71: tensor<128x128x1x1xf32>, %arg72: tensor<128xf32>, %arg73: tensor<128x128x3x3xf32>, %arg74: tensor<128xf32>, %arg75: tensor<128x512x1x1xf32>, %arg76: tensor<128xf32>, %arg77: tensor<256x256x1x1xf32>, %arg78: tensor<256xf32>, %arg79: tensor<128x256x1x1xf32>, %arg80: tensor<128xf32>, %arg81: tensor<64x256x1x1xf32>, %arg82: tensor<64xf32>, %arg83: tensor<64x64x1x1xf32>, %arg84: tensor<64xf32>, %arg85: tensor<64x64x3x3xf32>, %arg86: tensor<64xf32>, %arg87: tensor<64x256x1x1xf32>, %arg88: tensor<64xf32>, %arg89: tensor<128x128x1x1xf32>, %arg90: tensor<128xf32>, %arg91: tensor<128x128x3x3xf32>, %arg92: tensor<128xf32>, %arg93: tensor<128x256x1x1xf32>, %arg94: tensor<128xf32>, %arg95: tensor<128x128x1x1xf32>, %arg96: tensor<128xf32>, %arg97: tensor<128x128x3x3xf32>, %arg98: tensor<128xf32>, %arg99: tensor<128x256x1x1xf32>, %arg100: tensor<128xf32>, %arg101: tensor<256x256x1x1xf32>, %arg102: tensor<256xf32>, %arg103: tensor<256x256x3x3xf32>, %arg104: tensor<256xf32>, %arg105: tensor<256x512x1x1xf32>, %arg106: tensor<256xf32>, %arg107: tensor<256x256x1x1xf32>, %arg108: tensor<256xf32>, %arg109: tensor<256x256x3x3xf32>, %arg110: tensor<256xf32>, %arg111: tensor<256x512x1x1xf32>, %arg112: tensor<256xf32>, %arg113: tensor<512x512x1x1xf32>, %arg114: tensor<512xf32>, %arg115: tensor<255x128x1x1xf32>, %arg116: tensor<255xf32>, %arg117: tensor<i64>, %arg118: tensor<i64>, %arg119: tensor<i64>, %arg120: tensor<1xi64>, %arg121: tensor<1xi64>, %arg122: tensor<i64>, %arg123: tensor<1xi64>, %arg124: tensor<1xi64>, %arg125: tensor<1xi64>, %arg126: tensor<i64>, %arg127: tensor<1x3x1x1x2xf32>, %arg128: tensor<1xi64>, %arg129: tensor<1xi64>, %arg130: tensor<f32>, %arg131: tensor<f32>, %arg132: tensor<f32>, %arg133: tensor<1xi64>, %arg134: tensor<255x256x1x1xf32>, %arg135: tensor<255xf32>, %arg136: tensor<1x3x1x1x2xf32>, %arg137: tensor<f32>, %arg138: tensor<255x512x1x1xf32>, %arg139: tensor<255xf32>, %arg140: tensor<1x3x1x1x2xf32>, %arg141: tensor<f32>) -> (tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) {
    %0 = "top.ConvSiLU"(%arg0, %arg1, %arg2) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 6, 6>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 2, 2>}> : (tensor<?x3x?x?xf32>, tensor<32x3x6x6xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %1 = "top.ConvSiLU"(%0, %arg3, %arg4) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x32x?x?xf32>, tensor<64x32x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %2 = "top.ConvSiLU"(%1, %arg5, %arg6) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %3 = "top.ConvSiLU"(%2, %arg7, %arg8) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<32x32x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %4 = "top.ConvSiLUAdd"(%2, %3, %arg9, %arg10) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>, tensor<32x32x3x3xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %5 = "top.ConvSiLU"(%1, %arg11, %arg12) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %6 = "top.Concat"(%4, %5) <{axis = 1 : i64}> : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>) -> tensor<?x64x?x?xf32>
    %7 = "top.ConvSiLU"(%6, %arg13, %arg14) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %8 = "top.ConvSiLU"(%7, %arg15, %arg16) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x64x?x?xf32>, tensor<128x64x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %9 = "top.ConvSiLU"(%8, %arg17, %arg18) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %10 = "top.ConvSiLU"(%9, %arg19, %arg20) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %11 = "top.ConvSiLUAdd"(%9, %10, %arg21, %arg22) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %12 = "top.ConvSiLU"(%11, %arg23, %arg24) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %13 = "top.ConvSiLUAdd"(%11, %12, %arg25, %arg26) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %14 = "top.ConvSiLU"(%8, %arg27, %arg28) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %15 = "top.Concat"(%13, %14) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %16 = "top.ConvSiLU"(%15, %arg29, %arg30) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %17 = "top.ConvSiLU"(%16, %arg31, %arg32) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<256x128x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %18 = "top.ConvSiLU"(%17, %arg33, %arg34) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %19 = "top.ConvSiLU"(%18, %arg35, %arg36) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %20 = "top.ConvSiLUAdd"(%18, %19, %arg37, %arg38) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %21 = "top.ConvSiLU"(%20, %arg39, %arg40) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %22 = "top.ConvSiLUAdd"(%20, %21, %arg41, %arg42) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %23 = "top.ConvSiLU"(%22, %arg43, %arg44) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %24 = "top.ConvSiLUAdd"(%22, %23, %arg45, %arg46) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %25 = "top.ConvSiLU"(%17, %arg47, %arg48) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %26 = "top.Concat"(%24, %25) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %27 = "top.ConvSiLU"(%26, %arg49, %arg50) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %28 = "top.ConvSiLU"(%27, %arg51, %arg52) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<512x256x3x3xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %29 = "top.ConvSiLU"(%28, %arg53, %arg54) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %30 = "top.ConvSiLU"(%29, %arg55, %arg56) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %31 = "top.ConvSiLUAdd"(%29, %30, %arg57, %arg58) <{activation_is_lhs = false, dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %32 = "top.ConvSiLU"(%28, %arg59, %arg60) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %33 = "top.Concat"(%31, %32) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %34 = "top.ConvSiLU"(%33, %arg61, %arg62) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %35 = "top.ConvSiLU"(%34, %arg63, %arg64) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %36 = "top.MaxPool"(%35) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %37 = "top.MaxPool"(%36) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %38 = "top.MaxPool"(%37) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %39 = "top.Concat"(%35, %36, %37, %38) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x1024x?x?xf32>
    %40 = "top.ConvSiLU"(%39, %arg65, %arg66) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x1024x?x?xf32>, tensor<512x1024x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %41 = "top.ConvSiLU"(%40, %arg67, %arg68) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %42 = "top.Resize"(%41) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %43 = "top.Concat"(%42, %27) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %44 = "top.ConvSiLU"(%43, %arg69, %arg70) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %45 = "top.ConvSiLU"(%44, %arg71, %arg72) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %46 = "top.ConvSiLU"(%45, %arg73, %arg74) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %47 = "top.ConvSiLU"(%43, %arg75, %arg76) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %48 = "top.Concat"(%46, %47) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %49 = "top.ConvSiLU"(%48, %arg77, %arg78) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %50 = "top.ConvSiLU"(%49, %arg79, %arg80) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %51 = "top.Resize"(%50) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %52 = "top.Concat"(%51, %16) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %53 = "top.ConvSiLU"(%52, %arg81, %arg82) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %54 = "top.ConvSiLU"(%53, %arg83, %arg84) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %55 = "top.ConvSiLU"(%54, %arg85, %arg86) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %56 = "top.ConvSiLU"(%52, %arg87, %arg88) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %57 = "top.Concat"(%55, %56) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %58 = "top.ConvSiLU"(%57, %arg89, %arg90) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %59 = "top.ConvSiLU"(%58, %arg91, %arg92) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %60 = "top.Concat"(%59, %50) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %61 = "top.ConvSiLU"(%60, %arg93, %arg94) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %62 = "top.ConvSiLU"(%61, %arg95, %arg96) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %63 = "top.ConvSiLU"(%62, %arg97, %arg98) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %64 = "top.ConvSiLU"(%60, %arg99, %arg100) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %65 = "top.Concat"(%63, %64) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %66 = "top.ConvSiLU"(%65, %arg101, %arg102) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %67 = "top.ConvSiLU"(%66, %arg103, %arg104) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %68 = "top.Concat"(%67, %41) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %69 = "top.ConvSiLU"(%68, %arg105, %arg106) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %70 = "top.ConvSiLU"(%69, %arg107, %arg108) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %71 = "top.ConvSiLU"(%70, %arg109, %arg110) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %72 = "top.ConvSiLU"(%68, %arg111, %arg112) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %73 = "top.Concat"(%71, %72) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %74 = "top.ConvSiLU"(%73, %arg113, %arg114) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %75 = "top.Conv"(%58, %arg115, %arg116) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<255x128x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %76 = "top.Shape"(%75) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %77 = "top.Gather"(%76, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %78 = "top.Shape"(%75) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %79 = "top.Gather"(%78, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %80 = "top.Shape"(%75) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %81 = "top.Gather"(%80, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %82 = "top.Unsqueeze"(%77) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %83 = "top.Unsqueeze"(%79) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %84 = "top.Unsqueeze"(%81) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %85 = "top.Concat"(%82, %arg120, %arg121, %83, %84) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %86 = "top.Reshape"(%75, %85) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %87 = "top.Transpose"(%86) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %88 = "top.Range"(%arg117, %79, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %89 = "top.Range"(%arg117, %81, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %90 = "top.Reshape"(%88, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %91 = "top.Reshape"(%89, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %92 = "top.Shape"(%90) : (tensor<?xi64>) -> tensor<1xi64>
    %93 = "top.Shape"(%91) : (tensor<?xi64>) -> tensor<1xi64>
    %94 = "top.Concat"(%92, %93) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %95 = "top.Concat"(%92, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %96 = "top.Reshape"(%90, %95) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %97 = "top.Expand"(%96, %94) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %98 = "top.Concat"(%arg124, %93) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %99 = "top.Reshape"(%91, %98) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %100 = "top.Expand"(%99, %94) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %101 = "top.Unsqueeze"(%100) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %102 = "top.Unsqueeze"(%97) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %103 = "top.Concat"(%101, %102) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %104 = "top.Unsqueeze"(%79) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %105 = "top.Unsqueeze"(%81) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %106 = "top.Concat"(%arg124, %arg120, %104, %105, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %107 = "top.Reshape"(%106, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %108 = "top.Shape"(%107) : (tensor<?xi64>) -> tensor<1xi64>
    %109 = "top.ConstantOfShape"(%108) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %110 = "top.Mul"(%109, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %111 = "top.Equal"(%107, %110) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %112 = "top.Where"(%111, %109, %107) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %113 = "top.Expand"(%103, %112) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %114 = "top.Cast"(%113) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %115 = "top.Unsqueeze"(%79) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %116 = "top.Unsqueeze"(%81) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %117 = "top.Concat"(%arg124, %arg120, %115, %116, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %118 = "top.Reshape"(%117, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %119 = "top.Shape"(%118) : (tensor<?xi64>) -> tensor<1xi64>
    %120 = "top.ConstantOfShape"(%119) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %121 = "top.Mul"(%120, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %122 = "top.Equal"(%118, %121) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %123 = "top.Where"(%122, %120, %118) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %124 = "top.Expand"(%arg127, %123) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %125 = "top.Sigmoid"(%87) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %126 = "top.Slice"(%125, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %127 = "top.Mul"(%126, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %128 = "top.Sub"(%127, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %129 = "top.Add"(%128, %114) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %130 = "top.Mul"(%129, %arg132) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %131 = "top.Slice"(%125, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %132 = "top.Mul"(%131, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %133 = "top.Pow"(%132, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %134 = "top.Mul"(%133, %124) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %135 = "top.Slice"(%125, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %136 = "top.Concat"(%130, %134, %135) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %137 = "top.Unsqueeze"(%77) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %138 = "top.Concat"(%137, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %139 = "top.Reshape"(%136, %138) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %140 = "top.Conv"(%66, %arg134, %arg135) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<255x256x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %141 = "top.Shape"(%140) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %142 = "top.Gather"(%141, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %143 = "top.Shape"(%140) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %144 = "top.Gather"(%143, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %145 = "top.Shape"(%140) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %146 = "top.Gather"(%145, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %147 = "top.Unsqueeze"(%142) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %148 = "top.Unsqueeze"(%144) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %149 = "top.Unsqueeze"(%146) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %150 = "top.Concat"(%147, %arg120, %arg121, %148, %149) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %151 = "top.Reshape"(%140, %150) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %152 = "top.Transpose"(%151) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %153 = "top.Range"(%arg117, %144, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %154 = "top.Range"(%arg117, %146, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %155 = "top.Reshape"(%153, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %156 = "top.Reshape"(%154, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %157 = "top.Shape"(%155) : (tensor<?xi64>) -> tensor<1xi64>
    %158 = "top.Shape"(%156) : (tensor<?xi64>) -> tensor<1xi64>
    %159 = "top.Concat"(%157, %158) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %160 = "top.Concat"(%157, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %161 = "top.Reshape"(%155, %160) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %162 = "top.Expand"(%161, %159) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %163 = "top.Concat"(%arg124, %158) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %164 = "top.Reshape"(%156, %163) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %165 = "top.Expand"(%164, %159) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %166 = "top.Unsqueeze"(%165) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %167 = "top.Unsqueeze"(%162) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %168 = "top.Concat"(%166, %167) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %169 = "top.Unsqueeze"(%144) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %170 = "top.Unsqueeze"(%146) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %171 = "top.Concat"(%arg124, %arg120, %169, %170, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %172 = "top.Reshape"(%171, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %173 = "top.Shape"(%172) : (tensor<?xi64>) -> tensor<1xi64>
    %174 = "top.ConstantOfShape"(%173) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %175 = "top.Mul"(%174, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %176 = "top.Equal"(%172, %175) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %177 = "top.Where"(%176, %174, %172) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %178 = "top.Expand"(%168, %177) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %179 = "top.Cast"(%178) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %180 = "top.Unsqueeze"(%144) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %181 = "top.Unsqueeze"(%146) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %182 = "top.Concat"(%arg124, %arg120, %180, %181, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %183 = "top.Reshape"(%182, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %184 = "top.Shape"(%183) : (tensor<?xi64>) -> tensor<1xi64>
    %185 = "top.ConstantOfShape"(%184) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %186 = "top.Mul"(%185, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %187 = "top.Equal"(%183, %186) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %188 = "top.Where"(%187, %185, %183) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %189 = "top.Expand"(%arg136, %188) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %190 = "top.Sigmoid"(%152) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %191 = "top.Slice"(%190, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %192 = "top.Mul"(%191, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %193 = "top.Sub"(%192, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %194 = "top.Add"(%193, %179) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %195 = "top.Mul"(%194, %arg137) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %196 = "top.Slice"(%190, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %197 = "top.Mul"(%196, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %198 = "top.Pow"(%197, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %199 = "top.Mul"(%198, %189) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %200 = "top.Slice"(%190, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %201 = "top.Concat"(%195, %199, %200) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %202 = "top.Unsqueeze"(%142) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %203 = "top.Concat"(%202, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %204 = "top.Reshape"(%201, %203) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %205 = "top.Conv"(%74, %arg138, %arg139) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<255x512x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %206 = "top.Shape"(%205) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %207 = "top.Gather"(%206, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %208 = "top.Shape"(%205) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %209 = "top.Gather"(%208, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %210 = "top.Shape"(%205) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %211 = "top.Gather"(%210, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %212 = "top.Unsqueeze"(%207) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %213 = "top.Unsqueeze"(%209) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %214 = "top.Unsqueeze"(%211) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %215 = "top.Concat"(%212, %arg120, %arg121, %213, %214) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %216 = "top.Reshape"(%205, %215) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %217 = "top.Transpose"(%216) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %218 = "top.Range"(%arg117, %209, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %219 = "top.Range"(%arg117, %211, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %220 = "top.Reshape"(%218, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %221 = "top.Reshape"(%219, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %222 = "top.Shape"(%220) : (tensor<?xi64>) -> tensor<1xi64>
    %223 = "top.Shape"(%221) : (tensor<?xi64>) -> tensor<1xi64>
    %224 = "top.Concat"(%222, %223) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %225 = "top.Concat"(%222, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %226 = "top.Reshape"(%220, %225) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %227 = "top.Expand"(%226, %224) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %228 = "top.Concat"(%arg124, %223) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %229 = "top.Reshape"(%221, %228) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %230 = "top.Expand"(%229, %224) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %231 = "top.Unsqueeze"(%230) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %232 = "top.Unsqueeze"(%227) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %233 = "top.Concat"(%231, %232) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %234 = "top.Unsqueeze"(%209) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %235 = "top.Unsqueeze"(%211) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %236 = "top.Concat"(%arg124, %arg120, %234, %235, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %237 = "top.Reshape"(%236, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %238 = "top.Shape"(%237) : (tensor<?xi64>) -> tensor<1xi64>
    %239 = "top.ConstantOfShape"(%238) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %240 = "top.Mul"(%239, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %241 = "top.Equal"(%237, %240) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %242 = "top.Where"(%241, %239, %237) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %243 = "top.Expand"(%233, %242) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %244 = "top.Cast"(%243) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %245 = "top.Unsqueeze"(%209) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %246 = "top.Unsqueeze"(%211) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %247 = "top.Concat"(%arg124, %arg120, %245, %246, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %248 = "top.Reshape"(%247, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %249 = "top.Shape"(%248) : (tensor<?xi64>) -> tensor<1xi64>
    %250 = "top.ConstantOfShape"(%249) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %251 = "top.Mul"(%250, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %252 = "top.Equal"(%248, %251) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %253 = "top.Where"(%252, %250, %248) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %254 = "top.Expand"(%arg140, %253) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %255 = "top.Sigmoid"(%217) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %256 = "top.Slice"(%255, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %257 = "top.Mul"(%256, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %258 = "top.Sub"(%257, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %259 = "top.Add"(%258, %244) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %260 = "top.Mul"(%259, %arg141) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %261 = "top.Slice"(%255, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %262 = "top.Mul"(%261, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %263 = "top.Pow"(%262, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %264 = "top.Mul"(%263, %254) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %265 = "top.Slice"(%255, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %266 = "top.Concat"(%260, %264, %265) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %267 = "top.Unsqueeze"(%207) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %268 = "top.Concat"(%267, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %269 = "top.Reshape"(%266, %268) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %270 = "top.Concat"(%139, %204, %269) <{axis = 1 : i64}> : (tensor<?x?x?xf32>, tensor<?x?x?xf32>, tensor<?x?x?xf32>) -> tensor<?x?x?xf32>
    return %270, %87, %152, %217 : tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>
  }
}

