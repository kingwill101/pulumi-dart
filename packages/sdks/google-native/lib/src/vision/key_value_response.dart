// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A product label represented as a key-value pair.
class const KeyValueResponse({
  /// The key of the label attached to the product. Cannot be empty and cannot exceed 128 bytes.
  required final pulumi.Input<String> key,

  /// The value of the label attached to the product. Cannot be empty and cannot exceed 128 bytes.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
