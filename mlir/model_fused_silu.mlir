module {
  func.func @main(%arg0: tensor<?x3x?x?xf32>, %arg1: tensor<32x3x6x6xf32>, %arg2: tensor<32xf32>, %arg3: tensor<64x32x3x3xf32>, %arg4: tensor<64xf32>, %arg5: tensor<32x64x1x1xf32>, %arg6: tensor<32xf32>, %arg7: tensor<32x32x1x1xf32>, %arg8: tensor<32xf32>, %arg9: tensor<32x32x3x3xf32>, %arg10: tensor<32xf32>, %arg11: tensor<32x64x1x1xf32>, %arg12: tensor<32xf32>, %arg13: tensor<64x64x1x1xf32>, %arg14: tensor<64xf32>, %arg15: tensor<128x64x3x3xf32>, %arg16: tensor<128xf32>, %arg17: tensor<64x128x1x1xf32>, %arg18: tensor<64xf32>, %arg19: tensor<64x64x1x1xf32>, %arg20: tensor<64xf32>, %arg21: tensor<64x64x3x3xf32>, %arg22: tensor<64xf32>, %arg23: tensor<64x64x1x1xf32>, %arg24: tensor<64xf32>, %arg25: tensor<64x64x3x3xf32>, %arg26: tensor<64xf32>, %arg27: tensor<64x128x1x1xf32>, %arg28: tensor<64xf32>, %arg29: tensor<128x128x1x1xf32>, %arg30: tensor<128xf32>, %arg31: tensor<256x128x3x3xf32>, %arg32: tensor<256xf32>, %arg33: tensor<128x256x1x1xf32>, %arg34: tensor<128xf32>, %arg35: tensor<128x128x1x1xf32>, %arg36: tensor<128xf32>, %arg37: tensor<128x128x3x3xf32>, %arg38: tensor<128xf32>, %arg39: tensor<128x128x1x1xf32>, %arg40: tensor<128xf32>, %arg41: tensor<128x128x3x3xf32>, %arg42: tensor<128xf32>, %arg43: tensor<128x128x1x1xf32>, %arg44: tensor<128xf32>, %arg45: tensor<128x128x3x3xf32>, %arg46: tensor<128xf32>, %arg47: tensor<128x256x1x1xf32>, %arg48: tensor<128xf32>, %arg49: tensor<256x256x1x1xf32>, %arg50: tensor<256xf32>, %arg51: tensor<512x256x3x3xf32>, %arg52: tensor<512xf32>, %arg53: tensor<256x512x1x1xf32>, %arg54: tensor<256xf32>, %arg55: tensor<256x256x1x1xf32>, %arg56: tensor<256xf32>, %arg57: tensor<256x256x3x3xf32>, %arg58: tensor<256xf32>, %arg59: tensor<256x512x1x1xf32>, %arg60: tensor<256xf32>, %arg61: tensor<512x512x1x1xf32>, %arg62: tensor<512xf32>, %arg63: tensor<256x512x1x1xf32>, %arg64: tensor<256xf32>, %arg65: tensor<512x1024x1x1xf32>, %arg66: tensor<512xf32>, %arg67: tensor<256x512x1x1xf32>, %arg68: tensor<256xf32>, %arg69: tensor<128x512x1x1xf32>, %arg70: tensor<128xf32>, %arg71: tensor<128x128x1x1xf32>, %arg72: tensor<128xf32>, %arg73: tensor<128x128x3x3xf32>, %arg74: tensor<128xf32>, %arg75: tensor<128x512x1x1xf32>, %arg76: tensor<128xf32>, %arg77: tensor<256x256x1x1xf32>, %arg78: tensor<256xf32>, %arg79: tensor<128x256x1x1xf32>, %arg80: tensor<128xf32>, %arg81: tensor<64x256x1x1xf32>, %arg82: tensor<64xf32>, %arg83: tensor<64x64x1x1xf32>, %arg84: tensor<64xf32>, %arg85: tensor<64x64x3x3xf32>, %arg86: tensor<64xf32>, %arg87: tensor<64x256x1x1xf32>, %arg88: tensor<64xf32>, %arg89: tensor<128x128x1x1xf32>, %arg90: tensor<128xf32>, %arg91: tensor<128x128x3x3xf32>, %arg92: tensor<128xf32>, %arg93: tensor<128x256x1x1xf32>, %arg94: tensor<128xf32>, %arg95: tensor<128x128x1x1xf32>, %arg96: tensor<128xf32>, %arg97: tensor<128x128x3x3xf32>, %arg98: tensor<128xf32>, %arg99: tensor<128x256x1x1xf32>, %arg100: tensor<128xf32>, %arg101: tensor<256x256x1x1xf32>, %arg102: tensor<256xf32>, %arg103: tensor<256x256x3x3xf32>, %arg104: tensor<256xf32>, %arg105: tensor<256x512x1x1xf32>, %arg106: tensor<256xf32>, %arg107: tensor<256x256x1x1xf32>, %arg108: tensor<256xf32>, %arg109: tensor<256x256x3x3xf32>, %arg110: tensor<256xf32>, %arg111: tensor<256x512x1x1xf32>, %arg112: tensor<256xf32>, %arg113: tensor<512x512x1x1xf32>, %arg114: tensor<512xf32>, %arg115: tensor<255x128x1x1xf32>, %arg116: tensor<255xf32>, %arg117: tensor<i64>, %arg118: tensor<i64>, %arg119: tensor<i64>, %arg120: tensor<1xi64>, %arg121: tensor<1xi64>, %arg122: tensor<i64>, %arg123: tensor<1xi64>, %arg124: tensor<1xi64>, %arg125: tensor<1xi64>, %arg126: tensor<i64>, %arg127: tensor<1x3x1x1x2xf32>, %arg128: tensor<1xi64>, %arg129: tensor<1xi64>, %arg130: tensor<f32>, %arg131: tensor<f32>, %arg132: tensor<f32>, %arg133: tensor<1xi64>, %arg134: tensor<255x256x1x1xf32>, %arg135: tensor<255xf32>, %arg136: tensor<1x3x1x1x2xf32>, %arg137: tensor<f32>, %arg138: tensor<255x512x1x1xf32>, %arg139: tensor<255xf32>, %arg140: tensor<1x3x1x1x2xf32>, %arg141: tensor<f32>) -> (tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) {
    %0 = "top.Conv"(%arg0, %arg1, %arg2) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 6, 6>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 2, 2>}> : (tensor<?x3x?x?xf32>, tensor<32x3x6x6xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %1 = "top.SiLU"(%0) : (tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %2 = "top.Conv"(%1, %arg3, %arg4) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x32x?x?xf32>, tensor<64x32x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %3 = "top.SiLU"(%2) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %4 = "top.Conv"(%3, %arg5, %arg6) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %5 = "top.SiLU"(%4) : (tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %6 = "top.Conv"(%5, %arg7, %arg8) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<32x32x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %7 = "top.SiLU"(%6) : (tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %8 = "top.Conv"(%7, %arg9, %arg10) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x32x?x?xf32>, tensor<32x32x3x3xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %9 = "top.SiLU"(%8) : (tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %10 = "top.Add"(%5, %9) : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %11 = "top.Conv"(%3, %arg11, %arg12) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<32x64x1x1xf32>, tensor<32xf32>) -> tensor<?x32x?x?xf32>
    %12 = "top.SiLU"(%11) : (tensor<?x32x?x?xf32>) -> tensor<?x32x?x?xf32>
    %13 = "top.Concat"(%10, %12) <{axis = 1 : i64}> : (tensor<?x32x?x?xf32>, tensor<?x32x?x?xf32>) -> tensor<?x64x?x?xf32>
    %14 = "top.Conv"(%13, %arg13, %arg14) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %15 = "top.SiLU"(%14) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %16 = "top.Conv"(%15, %arg15, %arg16) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x64x?x?xf32>, tensor<128x64x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %17 = "top.SiLU"(%16) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %18 = "top.Conv"(%17, %arg17, %arg18) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %19 = "top.SiLU"(%18) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %20 = "top.Conv"(%19, %arg19, %arg20) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %21 = "top.SiLU"(%20) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %22 = "top.Conv"(%21, %arg21, %arg22) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %23 = "top.SiLU"(%22) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %24 = "top.Add"(%19, %23) : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %25 = "top.Conv"(%24, %arg23, %arg24) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %26 = "top.SiLU"(%25) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %27 = "top.Conv"(%26, %arg25, %arg26) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %28 = "top.SiLU"(%27) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %29 = "top.Add"(%24, %28) : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %30 = "top.Conv"(%17, %arg27, %arg28) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<64x128x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %31 = "top.SiLU"(%30) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %32 = "top.Concat"(%29, %31) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %33 = "top.Conv"(%32, %arg29, %arg30) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %34 = "top.SiLU"(%33) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %35 = "top.Conv"(%34, %arg31, %arg32) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<256x128x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %36 = "top.SiLU"(%35) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %37 = "top.Conv"(%36, %arg33, %arg34) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %38 = "top.SiLU"(%37) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %39 = "top.Conv"(%38, %arg35, %arg36) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %40 = "top.SiLU"(%39) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %41 = "top.Conv"(%40, %arg37, %arg38) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %42 = "top.SiLU"(%41) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %43 = "top.Add"(%38, %42) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %44 = "top.Conv"(%43, %arg39, %arg40) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %45 = "top.SiLU"(%44) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %46 = "top.Conv"(%45, %arg41, %arg42) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %47 = "top.SiLU"(%46) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %48 = "top.Add"(%43, %47) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %49 = "top.Conv"(%48, %arg43, %arg44) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %50 = "top.SiLU"(%49) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %51 = "top.Conv"(%50, %arg45, %arg46) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %52 = "top.SiLU"(%51) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %53 = "top.Add"(%48, %52) : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %54 = "top.Conv"(%36, %arg47, %arg48) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %55 = "top.SiLU"(%54) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %56 = "top.Concat"(%53, %55) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %57 = "top.Conv"(%56, %arg49, %arg50) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %58 = "top.SiLU"(%57) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %59 = "top.Conv"(%58, %arg51, %arg52) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<512x256x3x3xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %60 = "top.SiLU"(%59) : (tensor<?x512x?x?xf32>) -> tensor<?x512x?x?xf32>
    %61 = "top.Conv"(%60, %arg53, %arg54) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %62 = "top.SiLU"(%61) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %63 = "top.Conv"(%62, %arg55, %arg56) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %64 = "top.SiLU"(%63) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %65 = "top.Conv"(%64, %arg57, %arg58) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %66 = "top.SiLU"(%65) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %67 = "top.Add"(%62, %66) : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %68 = "top.Conv"(%60, %arg59, %arg60) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %69 = "top.SiLU"(%68) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %70 = "top.Concat"(%67, %69) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %71 = "top.Conv"(%70, %arg61, %arg62) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %72 = "top.SiLU"(%71) : (tensor<?x512x?x?xf32>) -> tensor<?x512x?x?xf32>
    %73 = "top.Conv"(%72, %arg63, %arg64) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %74 = "top.SiLU"(%73) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %75 = "top.MaxPool"(%74) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %76 = "top.MaxPool"(%75) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %77 = "top.MaxPool"(%76) <{ceil_mode = 0 : i64, kernel_shape = array<i64: 5, 5>, pads = array<i64: 2, 2, 2, 2>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %78 = "top.Concat"(%74, %75, %76, %77) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x1024x?x?xf32>
    %79 = "top.Conv"(%78, %arg65, %arg66) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x1024x?x?xf32>, tensor<512x1024x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %80 = "top.SiLU"(%79) : (tensor<?x512x?x?xf32>) -> tensor<?x512x?x?xf32>
    %81 = "top.Conv"(%80, %arg67, %arg68) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %82 = "top.SiLU"(%81) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %83 = "top.Resize"(%82) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %84 = "top.Concat"(%83, %58) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %85 = "top.Conv"(%84, %arg69, %arg70) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %86 = "top.SiLU"(%85) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %87 = "top.Conv"(%86, %arg71, %arg72) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %88 = "top.SiLU"(%87) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %89 = "top.Conv"(%88, %arg73, %arg74) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %90 = "top.SiLU"(%89) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %91 = "top.Conv"(%84, %arg75, %arg76) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<128x512x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %92 = "top.SiLU"(%91) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %93 = "top.Concat"(%90, %92) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %94 = "top.Conv"(%93, %arg77, %arg78) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %95 = "top.SiLU"(%94) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %96 = "top.Conv"(%95, %arg79, %arg80) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %97 = "top.SiLU"(%96) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %98 = "top.Resize"(%97) <{scales = array<i64: 1, 1, 2, 2>}> : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %99 = "top.Concat"(%98, %34) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %100 = "top.Conv"(%99, %arg81, %arg82) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %101 = "top.SiLU"(%100) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %102 = "top.Conv"(%101, %arg83, %arg84) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %103 = "top.SiLU"(%102) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %104 = "top.Conv"(%103, %arg85, %arg86) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x64x?x?xf32>, tensor<64x64x3x3xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %105 = "top.SiLU"(%104) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %106 = "top.Conv"(%99, %arg87, %arg88) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<64x256x1x1xf32>, tensor<64xf32>) -> tensor<?x64x?x?xf32>
    %107 = "top.SiLU"(%106) : (tensor<?x64x?x?xf32>) -> tensor<?x64x?x?xf32>
    %108 = "top.Concat"(%105, %107) <{axis = 1 : i64}> : (tensor<?x64x?x?xf32>, tensor<?x64x?x?xf32>) -> tensor<?x128x?x?xf32>
    %109 = "top.Conv"(%108, %arg89, %arg90) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %110 = "top.SiLU"(%109) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %111 = "top.Conv"(%110, %arg91, %arg92) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %112 = "top.SiLU"(%111) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %113 = "top.Concat"(%112, %97) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %114 = "top.Conv"(%113, %arg93, %arg94) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %115 = "top.SiLU"(%114) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %116 = "top.Conv"(%115, %arg95, %arg96) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %117 = "top.SiLU"(%116) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %118 = "top.Conv"(%117, %arg97, %arg98) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<128x128x3x3xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %119 = "top.SiLU"(%118) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %120 = "top.Conv"(%113, %arg99, %arg100) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<128x256x1x1xf32>, tensor<128xf32>) -> tensor<?x128x?x?xf32>
    %121 = "top.SiLU"(%120) : (tensor<?x128x?x?xf32>) -> tensor<?x128x?x?xf32>
    %122 = "top.Concat"(%119, %121) <{axis = 1 : i64}> : (tensor<?x128x?x?xf32>, tensor<?x128x?x?xf32>) -> tensor<?x256x?x?xf32>
    %123 = "top.Conv"(%122, %arg101, %arg102) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %124 = "top.SiLU"(%123) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %125 = "top.Conv"(%124, %arg103, %arg104) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 2, 2>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %126 = "top.SiLU"(%125) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %127 = "top.Concat"(%126, %82) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %128 = "top.Conv"(%127, %arg105, %arg106) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %129 = "top.SiLU"(%128) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %130 = "top.Conv"(%129, %arg107, %arg108) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %131 = "top.SiLU"(%130) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %132 = "top.Conv"(%131, %arg109, %arg110) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 3, 3>, pads = array<i64: 1, 1, 1, 1>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<256x256x3x3xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %133 = "top.SiLU"(%132) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %134 = "top.Conv"(%127, %arg111, %arg112) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<256x512x1x1xf32>, tensor<256xf32>) -> tensor<?x256x?x?xf32>
    %135 = "top.SiLU"(%134) : (tensor<?x256x?x?xf32>) -> tensor<?x256x?x?xf32>
    %136 = "top.Concat"(%133, %135) <{axis = 1 : i64}> : (tensor<?x256x?x?xf32>, tensor<?x256x?x?xf32>) -> tensor<?x512x?x?xf32>
    %137 = "top.Conv"(%136, %arg113, %arg114) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<512x512x1x1xf32>, tensor<512xf32>) -> tensor<?x512x?x?xf32>
    %138 = "top.SiLU"(%137) : (tensor<?x512x?x?xf32>) -> tensor<?x512x?x?xf32>
    %139 = "top.Conv"(%110, %arg115, %arg116) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x128x?x?xf32>, tensor<255x128x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %140 = "top.Shape"(%139) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %141 = "top.Gather"(%140, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %142 = "top.Shape"(%139) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %143 = "top.Gather"(%142, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %144 = "top.Shape"(%139) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %145 = "top.Gather"(%144, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %146 = "top.Unsqueeze"(%141) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %147 = "top.Unsqueeze"(%143) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %148 = "top.Unsqueeze"(%145) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %149 = "top.Concat"(%146, %arg120, %arg121, %147, %148) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %150 = "top.Reshape"(%139, %149) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %151 = "top.Transpose"(%150) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %152 = "top.Range"(%arg117, %143, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %153 = "top.Range"(%arg117, %145, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %154 = "top.Reshape"(%152, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %155 = "top.Reshape"(%153, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %156 = "top.Shape"(%154) : (tensor<?xi64>) -> tensor<1xi64>
    %157 = "top.Shape"(%155) : (tensor<?xi64>) -> tensor<1xi64>
    %158 = "top.Concat"(%156, %157) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %159 = "top.Concat"(%156, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %160 = "top.Reshape"(%154, %159) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %161 = "top.Expand"(%160, %158) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %162 = "top.Concat"(%arg124, %157) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %163 = "top.Reshape"(%155, %162) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %164 = "top.Expand"(%163, %158) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %165 = "top.Unsqueeze"(%164) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %166 = "top.Unsqueeze"(%161) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %167 = "top.Concat"(%165, %166) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %168 = "top.Unsqueeze"(%143) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %169 = "top.Unsqueeze"(%145) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %170 = "top.Concat"(%arg124, %arg120, %168, %169, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %171 = "top.Reshape"(%170, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %172 = "top.Shape"(%171) : (tensor<?xi64>) -> tensor<1xi64>
    %173 = "top.ConstantOfShape"(%172) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %174 = "top.Mul"(%173, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %175 = "top.Equal"(%171, %174) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %176 = "top.Where"(%175, %173, %171) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %177 = "top.Expand"(%167, %176) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %178 = "top.Cast"(%177) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %179 = "top.Unsqueeze"(%143) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %180 = "top.Unsqueeze"(%145) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %181 = "top.Concat"(%arg124, %arg120, %179, %180, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %182 = "top.Reshape"(%181, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %183 = "top.Shape"(%182) : (tensor<?xi64>) -> tensor<1xi64>
    %184 = "top.ConstantOfShape"(%183) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %185 = "top.Mul"(%184, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %186 = "top.Equal"(%182, %185) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %187 = "top.Where"(%186, %184, %182) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %188 = "top.Expand"(%arg127, %187) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %189 = "top.Sigmoid"(%151) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %190 = "top.Slice"(%189, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %191 = "top.Mul"(%190, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %192 = "top.Sub"(%191, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %193 = "top.Add"(%192, %178) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %194 = "top.Mul"(%193, %arg132) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %195 = "top.Slice"(%189, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %196 = "top.Mul"(%195, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %197 = "top.Pow"(%196, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %198 = "top.Mul"(%197, %188) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %199 = "top.Slice"(%189, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %200 = "top.Concat"(%194, %198, %199) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %201 = "top.Unsqueeze"(%141) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %202 = "top.Concat"(%201, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %203 = "top.Reshape"(%200, %202) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %204 = "top.Conv"(%124, %arg134, %arg135) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x256x?x?xf32>, tensor<255x256x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %205 = "top.Shape"(%204) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %206 = "top.Gather"(%205, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %207 = "top.Shape"(%204) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %208 = "top.Gather"(%207, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %209 = "top.Shape"(%204) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %210 = "top.Gather"(%209, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %211 = "top.Unsqueeze"(%206) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %212 = "top.Unsqueeze"(%208) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %213 = "top.Unsqueeze"(%210) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %214 = "top.Concat"(%211, %arg120, %arg121, %212, %213) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %215 = "top.Reshape"(%204, %214) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %216 = "top.Transpose"(%215) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %217 = "top.Range"(%arg117, %208, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %218 = "top.Range"(%arg117, %210, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %219 = "top.Reshape"(%217, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %220 = "top.Reshape"(%218, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %221 = "top.Shape"(%219) : (tensor<?xi64>) -> tensor<1xi64>
    %222 = "top.Shape"(%220) : (tensor<?xi64>) -> tensor<1xi64>
    %223 = "top.Concat"(%221, %222) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %224 = "top.Concat"(%221, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %225 = "top.Reshape"(%219, %224) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %226 = "top.Expand"(%225, %223) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %227 = "top.Concat"(%arg124, %222) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %228 = "top.Reshape"(%220, %227) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %229 = "top.Expand"(%228, %223) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %230 = "top.Unsqueeze"(%229) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %231 = "top.Unsqueeze"(%226) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %232 = "top.Concat"(%230, %231) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %233 = "top.Unsqueeze"(%208) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %234 = "top.Unsqueeze"(%210) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %235 = "top.Concat"(%arg124, %arg120, %233, %234, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %236 = "top.Reshape"(%235, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %237 = "top.Shape"(%236) : (tensor<?xi64>) -> tensor<1xi64>
    %238 = "top.ConstantOfShape"(%237) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %239 = "top.Mul"(%238, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %240 = "top.Equal"(%236, %239) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %241 = "top.Where"(%240, %238, %236) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %242 = "top.Expand"(%232, %241) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %243 = "top.Cast"(%242) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %244 = "top.Unsqueeze"(%208) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %245 = "top.Unsqueeze"(%210) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %246 = "top.Concat"(%arg124, %arg120, %244, %245, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %247 = "top.Reshape"(%246, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %248 = "top.Shape"(%247) : (tensor<?xi64>) -> tensor<1xi64>
    %249 = "top.ConstantOfShape"(%248) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %250 = "top.Mul"(%249, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %251 = "top.Equal"(%247, %250) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %252 = "top.Where"(%251, %249, %247) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %253 = "top.Expand"(%arg136, %252) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %254 = "top.Sigmoid"(%216) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %255 = "top.Slice"(%254, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %256 = "top.Mul"(%255, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %257 = "top.Sub"(%256, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %258 = "top.Add"(%257, %243) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %259 = "top.Mul"(%258, %arg137) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %260 = "top.Slice"(%254, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %261 = "top.Mul"(%260, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %262 = "top.Pow"(%261, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %263 = "top.Mul"(%262, %253) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %264 = "top.Slice"(%254, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %265 = "top.Concat"(%259, %263, %264) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %266 = "top.Unsqueeze"(%206) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %267 = "top.Concat"(%266, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %268 = "top.Reshape"(%265, %267) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %269 = "top.Conv"(%138, %arg138, %arg139) <{dilations = array<i64: 1, 1>, group = 1 : i64, kernel_shape = array<i64: 1, 1>, pads = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1>}> : (tensor<?x512x?x?xf32>, tensor<255x512x1x1xf32>, tensor<255xf32>) -> tensor<?x255x?x?xf32>
    %270 = "top.Shape"(%269) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %271 = "top.Gather"(%270, %arg117) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %272 = "top.Shape"(%269) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %273 = "top.Gather"(%272, %arg118) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %274 = "top.Shape"(%269) : (tensor<?x255x?x?xf32>) -> tensor<4xi64>
    %275 = "top.Gather"(%274, %arg119) <{axis = 0 : i64}> : (tensor<4xi64>, tensor<i64>) -> tensor<i64>
    %276 = "top.Unsqueeze"(%271) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %277 = "top.Unsqueeze"(%273) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %278 = "top.Unsqueeze"(%275) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %279 = "top.Concat"(%276, %arg120, %arg121, %277, %278) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %280 = "top.Reshape"(%269, %279) <{allowzero = 0 : i64}> : (tensor<?x255x?x?xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %281 = "top.Transpose"(%280) <{perm = array<i64: 0, 1, 3, 4, 2>}> : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %282 = "top.Range"(%arg117, %273, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %283 = "top.Range"(%arg117, %275, %arg122) : (tensor<i64>, tensor<i64>, tensor<i64>) -> tensor<?xi64>
    %284 = "top.Reshape"(%282, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %285 = "top.Reshape"(%283, %arg123) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<1xi64>) -> tensor<?xi64>
    %286 = "top.Shape"(%284) : (tensor<?xi64>) -> tensor<1xi64>
    %287 = "top.Shape"(%285) : (tensor<?xi64>) -> tensor<1xi64>
    %288 = "top.Concat"(%286, %287) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %289 = "top.Concat"(%286, %arg124) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %290 = "top.Reshape"(%284, %289) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %291 = "top.Expand"(%290, %288) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %292 = "top.Concat"(%arg124, %287) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>) -> tensor<2xi64>
    %293 = "top.Reshape"(%285, %292) <{allowzero = 0 : i64}> : (tensor<?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %294 = "top.Expand"(%293, %288) : (tensor<?x?xi64>, tensor<2xi64>) -> tensor<?x?xi64>
    %295 = "top.Unsqueeze"(%294) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %296 = "top.Unsqueeze"(%291) <{axes = array<i64: 2>}> : (tensor<?x?xi64>) -> tensor<?x?x1xi64>
    %297 = "top.Concat"(%295, %296) <{axis = 2 : i64}> : (tensor<?x?x1xi64>, tensor<?x?x1xi64>) -> tensor<?x?x2xi64>
    %298 = "top.Unsqueeze"(%273) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %299 = "top.Unsqueeze"(%275) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %300 = "top.Concat"(%arg124, %arg120, %298, %299, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %301 = "top.Reshape"(%300, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %302 = "top.Shape"(%301) : (tensor<?xi64>) -> tensor<1xi64>
    %303 = "top.ConstantOfShape"(%302) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %304 = "top.Mul"(%303, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %305 = "top.Equal"(%301, %304) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %306 = "top.Where"(%305, %303, %301) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %307 = "top.Expand"(%297, %306) : (tensor<?x?x2xi64>, tensor<5xi64>) -> tensor<?x?x?x?x?xi64>
    %308 = "top.Cast"(%307) : (tensor<?x?x?x?x?xi64>) -> tensor<?x?x?x?x?xf32>
    %309 = "top.Unsqueeze"(%273) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %310 = "top.Unsqueeze"(%275) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %311 = "top.Concat"(%arg124, %arg120, %309, %310, %arg125) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<5xi64>
    %312 = "top.Reshape"(%311, %arg123) <{allowzero = 0 : i64}> : (tensor<5xi64>, tensor<1xi64>) -> tensor<?xi64>
    %313 = "top.Shape"(%312) : (tensor<?xi64>) -> tensor<1xi64>
    %314 = "top.ConstantOfShape"(%313) <{value = 1 : i64}> : (tensor<1xi64>) -> tensor<?xi64>
    %315 = "top.Mul"(%314, %arg126) : (tensor<?xi64>, tensor<i64>) -> tensor<?xi64>
    %316 = "top.Equal"(%312, %315) : (tensor<?xi64>, tensor<?xi64>) -> tensor<?xi1>
    %317 = "top.Where"(%316, %314, %312) : (tensor<?xi1>, tensor<?xi64>, tensor<?xi64>) -> tensor<5xi64>
    %318 = "top.Expand"(%arg140, %317) : (tensor<1x3x1x1x2xf32>, tensor<5xi64>) -> tensor<?x?x?x?x?xf32>
    %319 = "top.Sigmoid"(%281) : (tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %320 = "top.Slice"(%319, %arg128, %arg125, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %321 = "top.Mul"(%320, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %322 = "top.Sub"(%321, %arg131) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %323 = "top.Add"(%322, %308) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %324 = "top.Mul"(%323, %arg141) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %325 = "top.Slice"(%319, %arg125, %arg129, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %326 = "top.Mul"(%325, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %327 = "top.Pow"(%326, %arg130) : (tensor<?x?x?x?x?xf32>, tensor<f32>) -> tensor<?x?x?x?x?xf32>
    %328 = "top.Mul"(%327, %318) : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %329 = "top.Slice"(%319, %arg129, %arg133, %arg129, %arg124) : (tensor<?x?x?x?x?xf32>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<?x?x?x?x?xf32>
    %330 = "top.Concat"(%324, %328, %329) <{axis = 4 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>) -> tensor<?x?x?x?x?xf32>
    %331 = "top.Unsqueeze"(%271) <{axes = array<i64: 0>}> : (tensor<i64>) -> tensor<1xi64>
    %332 = "top.Concat"(%331, %arg123, %arg121) <{axis = 0 : i64}> : (tensor<1xi64>, tensor<1xi64>, tensor<1xi64>) -> tensor<3xi64>
    %333 = "top.Reshape"(%330, %332) <{allowzero = 0 : i64}> : (tensor<?x?x?x?x?xf32>, tensor<3xi64>) -> tensor<?x?x?xf32>
    %334 = "top.Concat"(%203, %268, %333) <{axis = 1 : i64}> : (tensor<?x?x?xf32>, tensor<?x?x?xf32>, tensor<?x?x?xf32>) -> tensor<?x?x?xf32>
    return %334, %151, %216, %281 : tensor<?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>, tensor<?x?x?x?x?xf32>
  }
}

