// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_container_args_doc}
/// The set of arguments for Container.
/// {@endtemplate}
/// {@macro pulumi_index_container_args_doc}
class const ContainerArgs({
  required final pulumi.Input<List<String>> inputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': inputs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeInput(map['inputs'], (value) => pulumi.decodeList(value, pulumi.decodeString)),
    );
  }
}
