// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_storage_descriptor_schema_reference_schema_id.dart';

class const CatalogTableStorageDescriptorSchemaReference({
  /// Configuration block that contains schema identity fields. Either this or the `schemaVersionId` has to be provided. See `schemaId` below.
  final pulumi.Input<CatalogTableStorageDescriptorSchemaReferenceSchemaId?>?
  schemaId,

  /// Unique ID assigned to a version of the schema. Either this or the `schemaId` has to be provided.
  final pulumi.Input<String?>? schemaVersionId,

  /// Version number of the schema.
  required final pulumi.Input<int> schemaVersionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaId':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableStorageDescriptorSchemaReferenceSchemaId,
            Map<String, dynamic>
          >(schemaId, (value) => value.toMap()),
      'schemaVersionId': ?schemaVersionId,
      'schemaVersionNumber': schemaVersionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaId: pulumi.decodeOptionalObjectInput(
        map['schemaId'],
        CatalogTableStorageDescriptorSchemaReferenceSchemaId.fromMap,
      ),
      schemaVersionId: pulumi.decodeOptionalInput(
        map['schemaVersionId'],
        pulumi.decodeString,
      ),
      schemaVersionNumber: pulumi.decodeInput(
        map['schemaVersionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
