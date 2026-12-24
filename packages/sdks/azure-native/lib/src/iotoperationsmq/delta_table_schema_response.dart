// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Delta table schema properties
class const DeltaTableSchemaResponse({
  /// Delta table format supported.
  required final pulumi.Input<String> format,

  /// Delta table schema mapping.
  required final pulumi.Input<String> mapping,

  /// Delta table schema name.
  required final pulumi.Input<String> name,

  /// Delta table schema optional.
  required final pulumi.Input<bool> optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': format,
      'mapping': mapping,
      'name': name,
      'optional': optional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      mapping: pulumi.decodeInput(map['mapping'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeInput(map['optional'], pulumi.decodeBool),
    );
  }
}
