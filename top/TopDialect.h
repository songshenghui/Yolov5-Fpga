

#ifndef YOLO_TOP_DIALECT_H
#define YOLO_TOP_DIALECT_H

#include "mlir/Bytecode/BytecodeOpInterface.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/Dialect.h"
#include "mlir/IR/OpDefinition.h"

#include "TopDialect.h.inc"

#define GET_OP_CLASSES
#include "TopOps.h.inc"

#endif