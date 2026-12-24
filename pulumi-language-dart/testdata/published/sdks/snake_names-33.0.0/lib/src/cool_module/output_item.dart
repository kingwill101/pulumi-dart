// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OutputItem({
  required final pulumi.Input<String> nestedOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nested_output': nestedOutput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nestedOutput: pulumi.decodeInput(map['nested_output'], pulumi.decodeString),
    );
  }
}
