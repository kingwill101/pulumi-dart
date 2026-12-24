// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergTableSchemaField({
  /// A description of the field.
  final pulumi.Input<String?>? doc,

  /// The unique identifier of the field.
  required final pulumi.Input<int> id,

  /// The name of the partition field.
  required final pulumi.Input<String> name,

  /// Whether the field is required.
  required final pulumi.Input<bool> required,

  /// The type of the field. Primitive types are plain names such as `long`. List, map and
  /// struct types are JSON objects as defined by the
  /// [Iceberg spec](https://iceberg.apache.org/spec/#appendix-c-json-serialization),
  /// typically written with `jsonencode`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doc': ?doc,
      'id': id,
      'name': name,
      'required': required,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doc: pulumi.decodeOptionalInput(map['doc'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
