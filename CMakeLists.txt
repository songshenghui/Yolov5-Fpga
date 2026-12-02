cmake_minimum_required(VERSION 3.20)
project(YoloTop LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(MLIR REQUIRED CONFIG)
list(APPEND CMAKE_MODULE_PATH "${MLIR_CMAKE_DIR}" "${LLVM_CMAKE_DIR}")

include(TableGen)
include(AddLLVM)
include(AddMLIR)

include_directories(
  ${LLVM_INCLUDE_DIRS}
  ${MLIR_INCLUDE_DIRS}
  "${CMAKE_CURRENT_SOURCE_DIR}/top"
  "${CMAKE_CURRENT_BINARY_DIR}"
)
add_definitions(${LLVM_DEFINITIONS})

set(LLVM_TARGET_DEFINITIONS top/TopDialect.td)
mlir_tablegen(TopDialect.h.inc -gen-dialect-decls -dialect=top)
mlir_tablegen(TopDialect.cpp.inc -gen-dialect-defs -dialect=top)

set(LLVM_TARGET_DEFINITIONS top/TopOps.td)
mlir_tablegen(TopOps.h.inc -gen-op-decls)
mlir_tablegen(TopOps.cpp.inc -gen-op-defs)

add_public_tablegen_target(YoloTopIncGen)

add_executable(top-opt
  top/top-opt.cpp
  top/TopDialect.cpp
)
add_dependencies(top-opt YoloTopIncGen)

target_link_libraries(top-opt PRIVATE
  MLIROptLib
  MLIRFuncDialect
  MLIRIR
  MLIRTransforms
)