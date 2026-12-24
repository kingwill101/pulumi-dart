// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NestedInput({
  required final pulumi.Input<String> nestedValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nested_value': nestedValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nestedValue: pulumi.decodeInput(map['nested_value'], pulumi.decodeString),
    );
  }
}
