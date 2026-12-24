// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_table_schema_field.dart';

class const IcebergTableSchema({
  /// Structure is documented below.
  required final pulumi.Input<List<IcebergTableSchemaField>> fields,

  /// The field IDs that make up the identifier for the table.
  final pulumi.Input<List<int>?>? identifierFieldIds,

  /// (Output)
  /// The unique identifier of the schema.
  final pulumi.Input<int?>? schemaId,

  /// The type of the schema.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<IcebergTableSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  IcebergTableSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identifierFieldIds': ?identifierFieldIds,
      'schemaId': ?schemaId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, IcebergTableSchemaField.fromMap),
      ),
      identifierFieldIds: pulumi.decodeOptionalInput(
        map['identifierFieldIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      schemaId: pulumi.decodeOptionalInput(map['schemaId'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
