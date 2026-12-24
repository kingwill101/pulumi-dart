// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_magnetic_store_write_property.dart';
import 'get_table_retention_property.dart';
import 'get_table_schema.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// ARN that uniquely identifies the table.
  final String? arn,

  /// Time that table was created.
  final String? creationTime,
  final String? databaseName,

  /// Last time table was updated.
  final String? lastUpdatedTime,

  /// Object containing the following attributes to describe magnetic store writes.
  final List<GetTableMagneticStoreWriteProperty>? magneticStoreWriteProperties,

  /// Name of the timestream attribute used for a dimension key.
  final String? name,
  final String? region,

  /// Object containing the following attributes to describe the retention duration for the memory and magnetic stores.
  final List<GetTableRetentionProperty>? retentionProperties,

  /// Object containing the following attributes to describe the schema of the table.
  final List<GetTableSchema>? schemas,

  /// Current state of table.
  final String? tableStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'databaseName': ?databaseName,
      'lastUpdatedTime': ?lastUpdatedTime,
      'magneticStoreWriteProperties': ?switch (magneticStoreWriteProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTableMagneticStoreWriteProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'retentionProperties': ?switch (retentionProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTableRetentionProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'schemas': ?switch (schemas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableSchema, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tableStatus': ?tableStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      magneticStoreWriteProperties: pulumi.decodeOptional(
        map['magneticStoreWriteProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableMagneticStoreWriteProperty.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retentionProperties: pulumi.decodeOptional(
        map['retentionProperties'],
        (value) =>
            pulumi.decodeObjectList(value, GetTableRetentionProperty.fromMap),
      ),
      schemas: pulumi.decodeOptional(
        map['schemas'],
        (value) => pulumi.decodeObjectList(value, GetTableSchema.fromMap),
      ),
      tableStatus: pulumi.decodeOptional(
        map['tableStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
