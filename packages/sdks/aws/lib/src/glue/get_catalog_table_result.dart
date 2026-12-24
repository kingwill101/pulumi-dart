// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_table_partition_index.dart';
import 'get_catalog_table_partition_key.dart';
import 'get_catalog_table_storage_descriptor.dart';
import 'get_catalog_table_target_table.dart';

/// Result data returned by getCatalogTable.
class const GetCatalogTableResult({
  /// ARN of the Glue Table.
  final String? arn,

  /// ID of the Data Catalog in which the table resides.
  final String? catalogId,

  /// Name of the catalog database that contains the target table.
  final String? databaseName,

  /// Description of the table.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the target table.
  final String? name,

  /// Owner of the table.
  final String? owner,

  /// Map of initialization parameters for the SerDe, in key-value form.
  final Map<String, String>? parameters,

  /// Configuration block for a maximum of 3 partition indexes. See `partitionIndex` below.
  final List<GetCatalogTablePartitionIndex>? partitionIndices,

  /// Configuration block of columns by which the table is partitioned. Only primitive types are supported as partition keys. See `partitionKeys` below.
  final List<GetCatalogTablePartitionKey>? partitionKeys,
  final String? queryAsOfTime,

  /// Region of the target table.
  final String? region,

  /// Retention time for this table.
  final int? retention,

  /// Configuration block for information about the physical storage of this table. For more information, refer to the [Glue Developer Guide](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-catalog-tables.html#aws-glue-api-catalog-tables-StorageDescriptor). See `storageDescriptor` below.
  final List<GetCatalogTableStorageDescriptor>? storageDescriptors,

  /// Type of this table (EXTERNAL_TABLE, VIRTUAL_VIEW, etc.). While optional, some Athena DDL queries such as `ALTER TABLE` and `SHOW CREATE TABLE` will fail if this argument is empty.
  final String? tableType,

  /// Configuration block of a target table for resource linking. See `targetTable` below.
  final List<GetCatalogTableTargetTable>? targetTables,
  final int? transactionId,

  /// If the table is a view, the expanded text of the view; otherwise null.
  final String? viewExpandedText,

  /// If the table is a view, the original text of the view; otherwise null.
  final String? viewOriginalText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'catalogId': ?catalogId,
      'databaseName': ?databaseName,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'owner': ?owner,
      'parameters': ?parameters,
      'partitionIndices': ?switch (partitionIndices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogTablePartitionIndex,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'partitionKeys': ?switch (partitionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogTablePartitionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'queryAsOfTime': ?queryAsOfTime,
      'region': ?region,
      'retention': ?retention,
      'storageDescriptors': ?switch (storageDescriptors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogTableStorageDescriptor,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tableType': ?tableType,
      'targetTables': ?switch (targetTables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogTableTargetTable,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'transactionId': ?transactionId,
      'viewExpandedText': ?viewExpandedText,
      'viewOriginalText': ?viewOriginalText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      partitionIndices: pulumi.decodeOptional(
        map['partitionIndices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTablePartitionIndex.fromMap,
        ),
      ),
      partitionKeys: pulumi.decodeOptional(
        map['partitionKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogTablePartitionKey.fromMap),
      ),
      queryAsOfTime: pulumi.decodeOptional(
        map['queryAsOfTime'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retention: pulumi.decodeOptional(map['retention'], pulumi.decodeInt),
      storageDescriptors: pulumi.decodeOptional(
        map['storageDescriptors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTableStorageDescriptor.fromMap,
        ),
      ),
      tableType: pulumi.decodeOptional(map['tableType'], pulumi.decodeString),
      targetTables: pulumi.decodeOptional(
        map['targetTables'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogTableTargetTable.fromMap),
      ),
      transactionId: pulumi.decodeOptional(
        map['transactionId'],
        pulumi.decodeInt,
      ),
      viewExpandedText: pulumi.decodeOptional(
        map['viewExpandedText'],
        pulumi.decodeString,
      ),
      viewOriginalText: pulumi.decodeOptional(
        map['viewOriginalText'],
        pulumi.decodeString,
      ),
    );
  }
}
