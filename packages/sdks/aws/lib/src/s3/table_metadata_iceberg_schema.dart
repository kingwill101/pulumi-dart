// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_metadata_iceberg_schema_field.dart';

class const TableMetadataIcebergSchema({
  /// List of schema fields for the Iceberg table. Each field defines a column in the table schema. See `field` below.
  required final pulumi.Input<List<TableMetadataIcebergSchemaField>> fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<TableMetadataIcebergSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  TableMetadataIcebergSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          TableMetadataIcebergSchemaField.fromMap,
        ),
      ),
    );
  }
}
