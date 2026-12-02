import argparse
from collections import Counter

import onnx
from onnx import helper

def main():
    parse = argparse.ArgumentParser()
    parse.add_argument("model_path",help="onnx model path")
    args = parse.parse_args()

    model = onnx.load(args.model_path,load_external_data=False)
    graph = model.graph

    print("=== OP occurrence count ===")
    for op_type, count in Counter(node.op_type for node in graph.node).most_common():
        print(f"{op_type}:{count}")

    conv = next((node for node in graph.node if node.op_type == "Conv"), None)
    if conv is None:
        print("\n There are no Conv nodes in the model")
        return

    initializers = {tensor.name: tensor for tensor in graph.initializer}

    print("\n ==== first Conv ====")
    print("node name:", conv.name or "(None)")
    print("output:", list(conv.output))


    for role, name in zip(("Input","Weight","Bias"), conv.input):
        if not name:
            continue
        tensor = initializers.get(name)
        if tensor is None:
            print(f"{role}: {name}")
        else:
            print(f"{role}:{name}, shape={list(tensor.dims)}")

    if len(conv.input) < 3 or not conv.input[2]:
        print("Bias: None")
    print("attribute:")
    for attr in conv.attribute:
        print(f"{attr.name} = {helper.get_attribute_value(attr)}")



if __name__ == "__main__":
    main()