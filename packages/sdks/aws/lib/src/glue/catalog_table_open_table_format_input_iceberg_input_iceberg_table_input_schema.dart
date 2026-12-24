// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_schema_field.dart';

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchema({
  /// List of field definitions that make up the table schema. See `schema.fields` below.
  required final pulumi.Input<
    List<
      CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchemaField
    >
  >
  fields,

  /// List of field identifiers that uniquely identify records in the table, used for row-level operations and deduplication.
  final pulumi.Input<List<int>?>? identifierFieldIds,

  /// Unique identifier for this schema version within the Iceberg table's schema evolution history.
  final pulumi.Input<int?>? schemaId,

  /// Data type definition for this field as a JSON string, specifying the structure and format of the data it contains. Examples: `"long"`, `"string"`, `"timestamp"`, `"decimal(10,2)"`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<
              CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchemaField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchemaField,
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
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchemaField
              .fromMap,
        ),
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
