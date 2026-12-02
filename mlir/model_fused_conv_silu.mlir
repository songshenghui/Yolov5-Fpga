module {
  func.func @main(%arg0: tensor<?x3x?x?xf32>, %arg1: tensor<32x3x6x6xf32>, %arg2: tensor<32xf32>, %arg3: tensor<64x32x3x3xf32>, %arg4: tensor<64xf32>, %arg5: tensor<32x64x1x1xf32>, %arg6: tensor<32xf32>, %arg7: tensor<32x32x1x1xf32>, %arg8: tensor<32xf32>, %arg9: tensor<32x32x3x3xf32>, %arg10: tensor<32xf32>, %arg11: tensor<32x64x1x1xf32>, %arg12: tensor<32xf32>, %arg13: tensor<64x64x1x1xf32>, %arg14: tensor<64xf32>, %arg15: tensor<128x64x3x3xf32>, %arg16: tensor<128xf32>, %arg17: tensor<64x128x1x1xf32>, %arg18: tensor<64xf32>, %arg19: tensor<64x64x1x1xf32>, %arg20: tensor<64xf32>, %arg21: tensor<64x64x3x3xf32>, %arg22: tensor<64xf32>, %arg23: tensor<64x64x1x1xf32>, %arg24: tensor<64xf32>, %arg25: tensor<64x64x3x3xf32>, %arg26: tensor<64xf32>, %arg27: tensor<64x128x1x1xf32>, %arg28: tensor<64xf32>, %arg29: tensor<128x128x1x1xf32>, %arg30: tensor<128xf32>, %arg31: tensor<256x128x3x3xf32>, %arg32: tensor<256xf32>, %arg33: tensor<128x256x1x1xf32>, %arg34: tensor<128xf32>, %arg35: tensor<128x128x1x1xf32>, %arg36: tensor<128xf32>, %arg37: tensor<128x128x3x3xf32>, %arg38: tensor<128xf32>, %arg39: tensor<128x128x1x1xf32>, %arg40: tensor<128xf32>, %arg41: tensor<128x128x3x3xf32>, %arg42: tensor<128xf32>, %arg43: tensor<128x128x1x1xf32>, %arg44: tensor<128xf32>, %arg45: tensor<128x128x3x3xf32>, %arg46: tensor<128xf32>, %arg47: tensor<128x256x1x1xf32>, %arg48: tensor<128xf32>, %arg49: tensor<256x256x1x1xf32>, %arg50: tensor<256xf32>, %arg51: tensor<512x256x3x3xf32>, %arg52: tensor<512xf32>, %arg53: tensor<256x512x1x1xf32>, %arg54: tensor<256xf32>, %arg55: tensor<256x256x1x1xf32>, %arg56: tensor<256xf32>, %arg57: tensor<256x256x3x3xf32>, %arg58: tensor<256xf32>, %arg59: tensor<256x512x1x1xf32>, %arg60: tensor<256xf32>, %arg61: tensor<512x512x1x1xf32>, %arg62: tensor<512xf32>, %arg63: tensor<256x512x1x1xf32>, %arg64: tensor<256xf32>, %arg65: tensor<512x1024x1x1xf32>, %arg66: tensor<512xf32>, %arg67: tensor<256x512x1x1xf32>, %arg68: tensor<256xf32>, %arg69: tensor<128x512x1x1xf32>, %arg70: tensor<128xf32>, %arg71: tensor<128x128x1x1xf32>, %arg72: tensor<128xf32>, %arg73: tensor<128x128x3x3xf32>, %arg74: tensor<128xf32>, %arg75: tensor<128x512x1x1xf32>, %arg76: tensor<128xf32>, %arg77: tensor<256x256x1x1xf32>, %arg78: tensor<256xf32>, %arg79: tensor<128x256x1x1xf32>, %arg80: tensor<128xf32>, %arg81: tensor<64x256x1x1xf32>, %arg82: tensor<64xf32>, %arg83: tensor<64x64x1x1xf32>, %arg84: tensor<64xf32>, %arg85: tensor<64x64x3x3xf32>, %arg86: tensor<64xf32>, %arg87: tensor<64x256x1x1xf32>, %arg88: tensor<64xf32>, %arg89: tensor<128x128x1x1xf32>, %arg90: tensor<128xf32>, %arg91: tensor<128x128x3x3xf32>, %arg92: tensor<128xf32>, %arg93: tensor<128x256x1x1xf32>, %arg94: tensor<128xf32>, %arg95: tensor<128x128x1x1xf32>, %arg96: tensor<128xf32>, %arg97: tensor<128x128x3x3xf32>, %arg98: tensor<128xf32>, %arg99: tensor<128x256x1x1xf32>, %arg100: tensor<128xf32>, %arg101: tensor<256x256x1x1xf32>, %arg102: tensor<256xf32>, %arg103: tensor<256x256x3x3xf32>, %arg104: tensor<256xf32>, %arg105: tensor<256x512x1x1xf32>, %arg106: tensor<256xf32>, %arg107: tensor<256x256x1x1xf32>, %arg108: tensor<256xf32>, %arg109: tensor<256x256x3x3xf32>, %arg110: tensor<256xf32>, %arg111: tensor<256x512x1x1xf32>, %arg112: tensor<256xf32>, %arg113: tensor<512x512x1x1xf32>, %arg114: tensor<512xf32>, %arg115: tensor<255x128x1x1xf32>, %arg116: tensor<255xf32>, %arg117: tensor<i64>, %arg118: tensor<i64>, %arg119: tensor<i64>, %arg120: tensor<1xi64>, %arg121: tensor<1xi64>, %arg122: tensor<i64>, %arg123: tensor<1xi64>, %arg124: tensor<1xi64>, %arg125: tensor<1xi64>, %arg126: tensor<i64>, %arg127: tensor<1x3x1x1x2xf32>, %arg128: tensor<1xi64>, %arg129: tensor<1xi64>, %arg130: tensor<f32>, %arg131: tensor<f32>, %arg132: tensor<f32>, %arg133: tensor<1xi64>, %arg134: tensor<255x256x1x1xf32>, %arg135: tensor<255xf32>, %arg136: tensor<1x3x1x1x2xf32>, %arg137: tensor<f32>, %arg138: tensor<255x512x1x1xf32>, %arg139: tensor<255xf32>, %arg140: tensor<1x3x1x1x2xf32>, %arg141: tensor<f32>) -> (tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) {
    %0 = "top.ConvSiLU"(%arg0, %arg1, %arg2) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 6, 6>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 2, 2>}> : (tensor<?x3x?x?xf32>, tensor<32x3x6x6xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %1 = "top.ConvSiLU"(%0, %arg3, %arg4) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x32x?x?xf32>, tensor<64x32x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %2 = "top.ConvSiLU"(%1, %arg5, %arg6) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %3 = "top.ConvSiLU"(%2, %arg7, %arg8) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<32x32x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %4 = "top.ConvSiLU"(%3, %arg9, %arg10) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<32x32x3x3xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %5 = "top.Add"(%2, %4) : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %6 = "top.ConvSiLU"(%1, %arg11, %arg12) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %7 = "top.Concat"(%5, %6) <{axis = 1 : i64}> : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>) -> tensor<?x64x?x?xf32>
    %8 = "top.ConvSiLU"(%7, %arg13, %arg14) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %9 = "top.ConvSiLU"(%8, %arg15, %arg16) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x64x?x?xf32>, tensor<128x64x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %10 = "top.ConvSiLU"(%9, %arg17, %arg18) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %11 = "top.ConvSiLU"(%10, %arg19, %arg20) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %12 = "top.ConvSiLU"(%11, %arg21, %arg22) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %13 = "top.Add"(%10, %12) : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %14 = "top.ConvSiLU"(%13, %arg23, %arg24) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %15 = "top.ConvSiLU"(%14, %arg25, %arg26) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %16 = "top.Add"(%13, %15) : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %17 = "top.ConvSiLU"(%9, %arg27, %arg28) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %18 = "top.Concat"(%16, %17) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %19 = "top.ConvSiLU"(%18, %arg29, %arg30) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %20 = "top.ConvSiLU"(%19, %arg31, %arg32) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<256x128x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %21 = "top.ConvSiLU"(%20, %arg33, %arg34) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %22 = "top.ConvSiLU"(%21, %arg35, %arg36) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %23 = "top.ConvSiLU"(%22, %arg37, %arg38) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %24 = "top.Add"(%21, %23) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %25 = "top.ConvSiLU"(%24, %arg39, %arg40) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %26 = "top.ConvSiLU"(%25, %arg41, %arg42) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %27 = "top.Add"(%24, %26) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %28 = "top.ConvSiLU"(%27, %arg43, %arg44) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %29 = "top.ConvSiLU"(%28, %arg45, %arg46) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %30 = "top.Add"(%27, %29) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %31 = "top.ConvSiLU"(%20, %arg47, %arg48) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %32 = "top.Concat"(%30, %31) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %33 = "top.ConvSiLU"(%32, %arg49, %arg50) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %34 = "top.ConvSiLU"(%33, %arg51, %arg52) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<512x256x3x3xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %35 = "top.ConvSiLU"(%34, %arg53, %arg54) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %36 = "top.ConvSiLU"(%35, %arg55, %arg56) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %37 = "top.ConvSiLU"(%36, %arg57, %arg58) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %38 = "top.Add"(%35, %37) : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %39 = "top.ConvSiLU"(%34, %arg59, %arg60) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %40 = "top.Concat"(%38, %39) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %41 = "top.ConvSiLU"(%40, %arg61, %arg62) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %42 = "top.ConvSiLU"(%41, %arg63, %arg64) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %43 = "top.MaxPool"(%42) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %44 = "top.MaxPool"(%43) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %45 = "top.MaxPool"(%44) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %46 = "top.Concat"(%42, %43, %44, %45) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x1024x?x?xf32>
    %47 = "top.ConvSiLU"(%46, %arg65, %arg66) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x1024x?x?xf32>, tensor<512x1024x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %48 = "top.ConvSiLU"(%47, %arg67, %arg68) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %49 = "top.Resize"(%48) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %50 = "top.Concat"(%49, %33) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %51 = "top.ConvSiLU"(%50, %arg69, %arg70) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %52 = "top.ConvSiLU"(%51, %arg71, %arg72) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %53 = "top.ConvSiLU"(%52, %arg73, %arg74) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %54 = "top.ConvSiLU"(%50, %arg75, %arg76) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %55 = "top.Concat"(%53, %54) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %56 = "top.ConvSiLU"(%55, %arg77, %arg78) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %57 = "top.ConvSiLU"(%56, %arg79, %arg80) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %58 = "top.Resize"(%57) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %59 = "top.Concat"(%58, %19) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %60 = "top.ConvSiLU"(%59, %arg81, %arg82) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %61 = "top.ConvSiLU"(%60, %arg83, %arg84) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %62 = "top.ConvSiLU"(%61, %arg85, %arg86) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %63 = "top.ConvSiLU"(%59, %arg87, %arg88) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %64 = "top.Concat"(%62, %63) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %65 = "top.ConvSiLU"(%64, %arg89, %arg90) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %66 = "top.ConvSiLU"(%65, %arg91, %arg92) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %67 = "top.Concat"(%66, %57) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %68 = "top.ConvSiLU"(%67, %arg93, %arg94) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %69 = "top.ConvSiLU"(%68, %arg95, %arg96) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %70 = "top.ConvSiLU"(%69, %arg97, %arg98) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %71 = "top.ConvSiLU"(%67, %arg99, %arg100) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %72 = "top.Concat"(%70, %71) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %73 = "top.ConvSiLU"(%72, %arg101, %arg102) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %74 = "top.ConvSiLU"(%73, %arg103, %arg104) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %75 = "top.Concat"(%74, %48) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %76 = "top.ConvSiLU"(%75, %arg105, %arg106) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %77 = "top.ConvSiLU"(%76, %arg107, %arg108) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %78 = "top.ConvSiLU"(%77, %arg109, %arg110) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %79 = "top.ConvSiLU"(%75, %arg111, %arg112) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %80 = "top.Concat"(%78, %79) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %81 = "top.ConvSiLU"(%80, %arg113, %arg114) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %82 = "top.Conv"(%65, %arg115, %arg116) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<255x128x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %83 = "top.Shape"(%82) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %84 = "top.Gather"(%83, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %85 = "top.Shape"(%82) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %86 = "top.Gather"(%85, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %87 = "top.Shape"(%82) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %88 = "top.Gather"(%87, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %89 = "top.Unsqueeze"(%84) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %90 = "top.Unsqueeze"(%86) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %91 = "top.Unsqueeze"(%88) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %92 = "top.Concat"(%89, %arg120, %arg121, %90, %91) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %93 = "top.Reshape"(%82, %92) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %94 = "top.Transpose"(%93) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %95 = "top.Range"(%arg117, %86, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %96 = "top.Range"(%arg117, %88, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %97 = "top.Reshape"(%95, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %98 = "top.Reshape"(%96, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %99 = "top.Shape"(%97) : (tensor<?xi64>) -> tensor<1xi64>
    %100 = "top.Shape"(%98) : (tensor<?xi64>) -> tensor<1xi64>
    %101 = "top.Concat"(%99, %100) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %102 = "top.Concat"(%99, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %103 = "top.Reshape"(%97, %102) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %104 = "top.Expand"(%103, %101) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %105 = "top.Concat"(%arg124, %100) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %106 = "top.Reshape"(%98, %105) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %107 = "top.Expand"(%106, %101) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %108 = "top.Unsqueeze"(%107) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %109 = "top.Unsqueeze"(%104) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %110 = "top.Concat"(%108, %109) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %111 = "top.Unsqueeze"(%86) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %112 = "top.Unsqueeze"(%88) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %113 = "top.Concat"(%arg124, %arg120, %111, %112, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %114 = "top.Reshape"(%113, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %115 = "top.Shape"(%114) : (tensor<?xi64>) -> tensor<1xi64>
    %116 = "top.ConstantOfShape"(%115) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %117 = "top.Mul"(%116, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %118 = "top.Equal"(%114, %117) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %119 = "top.Where"(%118, %116, %114) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %120 = "top.Expand"(%110, %119) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %121 = "top.Cast"(%120) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %122 = "top.Unsqueeze"(%86) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %123 = "top.Unsqueeze"(%88) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %124 = "top.Concat"(%arg124, %arg120, %122, %123, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %125 = "top.Reshape"(%124, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %126 = "top.Shape"(%125) : (tensor<?xi64>) -> tensor<1xi64>
    %127 = "top.ConstantOfShape"(%126) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %128 = "top.Mul"(%127, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %129 = "top.Equal"(%125, %128) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %130 = "top.Where"(%129, %127, %125) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %131 = "top.Expand"(%arg127, %130) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %132 = "top.Sigmoid"(%94) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %133 = "top.Slice"(%132, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %134 = "top.Mul"(%133, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %135 = "top.Sub"(%134, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %136 = "top.Add"(%135, %121) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %137 = "top.Mul"(%136, %arg132) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %138 = "top.Slice"(%132, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %139 = "top.Mul"(%138, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %140 = "top.Pow"(%139, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %141 = "top.Mul"(%140, %131) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %142 = "top.Slice"(%132, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %143 = "top.Concat"(%137, %141, %142) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %144 = "top.Unsqueeze"(%84) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %145 = "top.Concat"(%144, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %146 = "top.Reshape"(%143, %145) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %147 = "top.Conv"(%73, %arg134, %arg135) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<255x256x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %148 = "top.Shape"(%147) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %149 = "top.Gather"(%148, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %150 = "top.Shape"(%147) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %151 = "top.Gather"(%150, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %152 = "top.Shape"(%147) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %153 = "top.Gather"(%152, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %154 = "top.Unsqueeze"(%149) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %155 = "top.Unsqueeze"(%151) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %156 = "top.Unsqueeze"(%153) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %157 = "top.Concat"(%154, %arg120, %arg121, %155, %156) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %158 = "top.Reshape"(%147, %157) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %159 = "top.Transpose"(%158) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %160 = "top.Range"(%arg117, %151, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %161 = "top.Range"(%arg117, %153, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %162 = "top.Reshape"(%160, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %163 = "top.Reshape"(%161, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %164 = "top.Shape"(%162) : (tensor<?xi64>) -> tensor<1xi64>
    %165 = "top.Shape"(%163) : (tensor<?xi64>) -> tensor<1xi64>
    %166 = "top.Concat"(%164, %165) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %167 = "top.Concat"(%164, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %168 = "top.Reshape"(%162, %167) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %169 = "top.Expand"(%168, %166) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %170 = "top.Concat"(%arg124, %165) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %171 = "top.Reshape"(%163, %170) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %172 = "top.Expand"(%171, %166) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %173 = "top.Unsqueeze"(%172) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %174 = "top.Unsqueeze"(%169) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %175 = "top.Concat"(%173, %174) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %176 = "top.Unsqueeze"(%151) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %177 = "top.Unsqueeze"(%153) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %178 = "top.Concat"(%arg124, %arg120, %176, %177, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %179 = "top.Reshape"(%178, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %180 = "top.Shape"(%179) : (tensor<?xi64>) -> tensor<1xi64>
    %181 = "top.ConstantOfShape"(%180) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %182 = "top.Mul"(%181, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %183 = "top.Equal"(%179, %182) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %184 = "top.Where"(%183, %181, %179) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %185 = "top.Expand"(%175, %184) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %186 = "top.Cast"(%185) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %187 = "top.Unsqueeze"(%151) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %188 = "top.Unsqueeze"(%153) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %189 = "top.Concat"(%arg124, %arg120, %187, %188, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %190 = "top.Reshape"(%189, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %191 = "top.Shape"(%190) : (tensor<?xi64>) -> tensor<1xi64>
    %192 = "top.ConstantOfShape"(%191) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %193 = "top.Mul"(%192, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %194 = "top.Equal"(%190, %193) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %195 = "top.Where"(%194, %192, %190) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %196 = "top.Expand"(%arg136, %195) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %197 = "top.Sigmoid"(%159) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %198 = "top.Slice"(%197, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %199 = "top.Mul"(%198, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %200 = "top.Sub"(%199, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %201 = "top.Add"(%200, %186) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %202 = "top.Mul"(%201, %arg137) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %203 = "top.Slice"(%197, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %204 = "top.Mul"(%203, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %205 = "top.Pow"(%204, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %206 = "top.Mul"(%205, %196) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %207 = "top.Slice"(%197, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %208 = "top.Concat"(%202, %206, %207) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %209 = "top.Unsqueeze"(%149) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %210 = "top.Concat"(%209, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %211 = "top.Reshape"(%208, %210) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %212 = "top.Conv"(%81, %arg138, %arg139) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<255x512x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %213 = "top.Shape"(%212) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %214 = "top.Gather"(%213, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %215 = "top.Shape"(%212) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %216 = "top.Gather"(%215, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %217 = "top.Shape"(%212) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %218 = "top.Gather"(%217, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %219 = "top.Unsqueeze"(%214) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %220 = "top.Unsqueeze"(%216) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %221 = "top.Unsqueeze"(%218) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %222 = "top.Concat"(%219, %arg120, %arg121, %220, %221) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %223 = "top.Reshape"(%212, %222) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %224 = "top.Transpose"(%223) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %225 = "top.Range"(%arg117, %216, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %226 = "top.Range"(%arg117, %218, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %227 = "top.Reshape"(%225, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %228 = "top.Reshape"(%226, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %229 = "top.Shape"(%227) : (tensor<?xi64>) -> tensor<1xi64>
    %230 = "top.Shape"(%228) : (tensor<?xi64>) -> tensor<1xi64>
    %231 = "top.Concat"(%229, %230) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %232 = "top.Concat"(%229, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %233 = "top.Reshape"(%227, %232) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %234 = "top.Expand"(%233, %231) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %235 = "top.Concat"(%arg124, %230) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %236 = "top.Reshape"(%228, %235) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %237 = "top.Expand"(%236, %231) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %238 = "top.Unsqueeze"(%237) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %239 = "top.Unsqueeze"(%234) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %240 = "top.Concat"(%238, %239) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %241 = "top.Unsqueeze"(%216) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %242 = "top.Unsqueeze"(%218) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %243 = "top.Concat"(%arg124, %arg120, %241, %242, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %244 = "top.Reshape"(%243, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %245 = "top.Shape"(%244) : (tensor<?xi64>) -> tensor<1xi64>
    %246 = "top.ConstantOfShape"(%245) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %247 = "top.Mul"(%246, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %248 = "top.Equal"(%244, %247) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %249 = "top.Where"(%248, %246, %244) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %250 = "top.Expand"(%240, %249) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %251 = "top.Cast"(%250) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %252 = "top.Unsqueeze"(%216) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %253 = "top.Unsqueeze"(%218) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %254 = "top.Concat"(%arg124, %arg120, %252, %253, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %255 = "top.Reshape"(%254, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %256 = "top.Shape"(%255) : (tensor<?xi64>) -> tensor<1xi64>
    %257 = "top.ConstantOfShape"(%256) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %258 = "top.Mul"(%257, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %259 = "top.Equal"(%255, %258) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %260 = "top.Where"(%259, %257, %255) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %261 = "top.Expand"(%arg140, %260) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %262 = "top.Sigmoid"(%224) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %263 = "top.Slice"(%262, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %264 = "top.Mul"(%263, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %265 = "top.Sub"(%264, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %266 = "top.Add"(%265, %251) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %267 = "top.Mul"(%266, %arg141) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %268 = "top.Slice"(%262, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %269 = "top.Mul"(%268, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %270 = "top.Pow"(%269, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %271 = "top.Mul"(%270, %261) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %272 = "top.Slice"(%262, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %273 = "top.Concat"(%267, %271, %272) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %274 = "top.Unsqueeze"(%214) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %275 = "top.Concat"(%274, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %276 = "top.Reshape"(%273, %275) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %277 = "top.Concat"(%146, %211, %276) <{axis = 1 : i64}> : (tensor<?x?x?xf32>, tensor<?x?x?xf32>, tensor<?x?x?xf32>) -> tensor<?x?x?xf32>
    return %277, %94, %159, %224 : tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>
  }
}

