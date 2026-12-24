// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_table_storage_descriptor_schema_reference_schema_id.dart';

class const GetCatalogTableStorageDescriptorSchemaReference({
  /// Configuration block that contains schema identity fields. See `schemaId` below.
  required final pulumi.Input<
    List<GetCatalogTableStorageDescriptorSchemaReferenceSchemaId>
  >
  schemaIds,

  /// Unique ID assigned to a version of the schema.
  required final pulumi.Input<String> schemaVersionId,

  /// Version number of the schema.
  required final pulumi.Input<int> schemaVersionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaIds':
          pulumi.Input.mapInputValue<
            List<GetCatalogTableStorageDescriptorSchemaReferenceSchemaId>,
            List<Map<String, dynamic>>
          >(
            schemaIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogTableStorageDescriptorSchemaReferenceSchemaId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaVersionId': schemaVersionId,
      'schemaVersionNumber': schemaVersionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaIds: pulumi.decodeInput(
        map['schemaIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptorSchemaReferenceSchemaId.fromMap,
        ),
      ),
      schemaVersionId: pulumi.decodeInput(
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
