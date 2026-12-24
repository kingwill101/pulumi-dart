// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Blob index tag based filtering for blob objects
class const TagFilterResponse({
  /// This is the filter tag name, it can have 1 - 128 characters
  required final pulumi.Input<String> name,

  /// This is the comparison operator which is used for object comparison and filtering. Only == (equality operator) is currently supported
  required final pulumi.Input<String> op,

  /// This is the filter tag value field used for tag based filtering, it can have 0 - 256 characters
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'op': op, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
