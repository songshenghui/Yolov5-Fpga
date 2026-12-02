#include "TopDialect.h"

#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/IR/DialectRegistry.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"

#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"

namespace {

  struct FuseConvSiLUAddPattern : mlir::OpRewritePattern<yolo::top::AddOp> {
  using OpRewritePattern::OpRewritePattern;

  mlir::LogicalResult
  matchAndRewrite(yolo::top::AddOp add,
                  mlir::PatternRewriter &rewriter) const override {
    for (unsigned index = 0; index < 2; ++index) {
      mlir::Value value = add->getOperand(index);
      mlir::Value skip = add->getOperand(1 - index);
      auto convSilu = value.getDefiningOp<yolo::top::ConvSiLUOp>();
      if (!convSilu || !value.hasOneUse() ||
          value.getType() != skip.getType() ||
          value.getType() != add.getOutput().getType())
        continue;

      mlir::OperationState state(add.getLoc(), "top.ConvSiLUAdd");
      state.addOperands(skip);
      state.addOperands(convSilu->getOperands());
      state.addAttributes(convSilu->getAttrs());
      state.addAttribute("activation_is_lhs", rewriter.getBoolAttr(index == 0));
      state.addTypes(add.getOutput().getType());
      auto *fused = rewriter.create(state);

      rewriter.replaceOp(add, fused->getResults());
      rewriter.eraseOp(convSilu);
      return mlir::success();
    }
    return mlir::failure();
  }
};

struct FuseConvSiLUPattern : mlir::OpRewritePattern<yolo::top::SiLUOp> {
  using OpRewritePattern::OpRewritePattern;

  mlir::LogicalResult
  matchAndRewrite(yolo::top::SiLUOp silu,
                  mlir::PatternRewriter &rewriter) const override {
    auto value = silu.getInput();
    auto conv = value.getDefiningOp<yolo::top::ConvOp>();
    if (!conv || !value.hasOneUse() ||
        !value.getType().getElementType().isF32() ||
        value.getType() != silu.getOutput().getType())
      return mlir::failure();

    mlir::OperationState state(silu.getLoc(),
                               yolo::top::ConvSiLUOp::getOperationName());
    state.addOperands(conv->getOperands());
    state.addAttributes(conv->getAttrs());
    state.addTypes(silu.getOutput().getType());
    auto *fused = rewriter.create(state);

    rewriter.replaceOp(silu, fused->getResults());
    rewriter.eraseOp(conv);
    return mlir::success();
  }
};

struct FuseSiLUPattern : mlir::RewritePattern {
  explicit FuseSiLUPattern(mlir::MLIRContext *context)
      : RewritePattern("top.Mul", /*benefit=*/1, context) {}

  mlir::LogicalResult
  matchAndRewrite(mlir::Operation *mul,
                  mlir::PatternRewriter &rewriter) const override {
    // Try both operand orders: x * sigmoid(x) and sigmoid(x) * x.
    for (unsigned sigmoidIndex = 0; sigmoidIndex < 2; ++sigmoidIndex) {
      mlir::Value sigmoidResult = mul->getOperand(sigmoidIndex);
      mlir::Value x = mul->getOperand(1 - sigmoidIndex);
      mlir::Operation *sigmoid = sigmoidResult.getDefiningOp();

      if (!sigmoid || sigmoid->getName().getStringRef() != "top.Sigmoid")
        continue;

      if (sigmoid->getOperand(0) != x)
        continue;

      auto type = mlir::dyn_cast<mlir::RankedTensorType>(x.getType());
      if (!type || !type.getElementType().isF32() ||
          sigmoidResult.getType() != type ||
          mul->getResult(0).getType() != type)
        continue;

      mlir::OperationState state(mul->getLoc(), "top.SiLU");
      state.addOperands(x);
      state.addTypes(type);
      mlir::Operation *silu = rewriter.create(state);

      rewriter.replaceOp(mul, silu->getResults());

      if (sigmoidResult.use_empty())
        rewriter.eraseOp(sigmoid);

      return mlir::success();
    }
    return mlir::failure();
  }
};

struct FuseSiLUPass
    : mlir::PassWrapper<FuseSiLUPass,
                        mlir::OperationPass<mlir::func::FuncOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(FuseSiLUPass)

  llvm::StringRef getArgument() const override { return "fuse-silu"; }

  llvm::StringRef getDescription() const override {
    return "Fuse x * sigmoid(x) into top.SiLU";
  }

  void runOnOperation() override {
    mlir::RewritePatternSet patterns(&getContext());
    patterns.add<FuseSiLUPattern>(&getContext());

    if (mlir::failed(
            mlir::applyPatternsGreedily(getOperation(), std::move(patterns))))
      signalPassFailure();
  }
};
struct FuseConvPass
    : mlir::PassWrapper<FuseConvPass,
                        mlir::OperationPass<mlir::func::FuncOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(FuseConvPass)

  llvm::StringRef getArgument() const override { return "fuse-conv"; }

  void runOnOperation() override {
    mlir::RewritePatternSet patterns(&getContext());
    patterns.add<FuseConvSiLUPattern, FuseConvSiLUAddPattern>(&getContext());

    if (mlir::failed(
            mlir::applyPatternsGreedily(getOperation(), std::move(patterns))))
      signalPassFailure();
  }
};

} // namespace
int main(int argc, char **argv) {
  mlir::DialectRegistry registry;
  registry.insert<yolo::top::TopDialect, mlir::func::FuncDialect>();

  mlir::PassRegistration<FuseSiLUPass> registration;
  mlir::PassRegistration<FuseConvPass> convRegistration;
  

  return mlir::asMainReturnCode(
      mlir::MlirOptMain(argc, argv, "YOLO Top dialect tool\n", registry));
}
