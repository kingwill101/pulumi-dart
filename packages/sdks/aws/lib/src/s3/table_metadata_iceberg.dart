// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_metadata_iceberg_schema.dart';

class const TableMetadataIceberg({
  /// Map of configuration properties for the Iceberg table, for example `write.distribution-mode` and `write.sort-order`.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Schema configuration for the Iceberg table. See `schema` below.
  required final pulumi.Input<TableMetadataIcebergSchema> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'schema':
          pulumi.Input.mapInputValue<
            TableMetadataIcebergSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        TableMetadataIcebergSchema.fromMap,
      ),
    );
  }
}
