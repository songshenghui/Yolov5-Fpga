#include "TopDialect.h"

#include "mlir/IR/Builders.h"
#include "mlir/IR/DialectImplementation.h"

#include "TopDialect.cpp.inc"

#define GET_OP_CLASSES
#include "TopOps.cpp.inc"


void yolo::top::TopDialect::initialize(){
    addOperations<
    #define GET_OP_LIST
    #include "TopOps.cpp.inc"
    >();
}