// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_column_schema_highest_indexing_type.dart';
import 'google_cloud_datacatalog_v1_column_schema_looker_column_spec.dart';

/// A column within a schema. Columns can be nested inside other columns.
class const GoogleCloudDatacatalogV1ColumnSchema({
  /// Name of the column. Must be a UTF-8 string without dots (.). The maximum size is 64 bytes.
  required final pulumi.Input<String> column,

  /// Optional. Default value for the column.
  final pulumi.Input<String?>? defaultValue,

  /// Optional. Description of the column. Default value is an empty string. The description must be a UTF-8 string with the maximum size of 2000 bytes.
  final pulumi.Input<String?>? description,

  /// Optional. Garbage collection policy for the column or column family. Applies to systems like Cloud Bigtable.
  final pulumi.Input<String?>? gcRule,

  /// Optional. Most important inclusion of this column.
  final pulumi.Input<GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType?>?
  highestIndexingType,

  /// Looker specific column info of this column.
  final pulumi.Input<GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec?>?
  lookerColumnSpec,

  /// Optional. A column's mode indicates whether values in this column are required, nullable, or repeated. Only `NULLABLE`, `REQUIRED`, and `REPEATED` values are supported. Default mode is `NULLABLE`.
  final pulumi.Input<String?>? mode,

  /// Optional. Ordinal position
  final pulumi.Input<int?>? ordinalPosition,

  /// Optional. Schema of sub-columns. A column can have zero or more sub-columns.
  final pulumi.Input<List<GoogleCloudDatacatalogV1ColumnSchema>?>? subcolumns,

  /// Type of the column. Must be a UTF-8 string with the maximum size of 128 bytes.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'defaultValue': ?defaultValue,
      'description': ?description,
      'gcRule': ?gcRule,
      'highestIndexingType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType,
            String
          >(highestIndexingType, (value) => value.wireValue),
      'lookerColumnSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec,
            Map<String, dynamic>
          >(lookerColumnSpec, (value) => value.toMap()),
      'mode': ?mode,
      'ordinalPosition': ?ordinalPosition,
      'subcolumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDatacatalogV1ColumnSchema>,
            List<Map<String, dynamic>>
          >(
            subcolumns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1ColumnSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gcRule: pulumi.decodeOptionalInput(map['gcRule'], pulumi.decodeString),
      highestIndexingType: pulumi.decodeEnumOptionalInput(
        map['highestIndexingType'],
        GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType.fromValue,
      ),
      lookerColumnSpec: pulumi.decodeOptionalObjectInput(
        map['lookerColumnSpec'],
        GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      ordinalPosition: pulumi.decodeOptionalInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
      subcolumns: pulumi.decodeOptionalInput(
        map['subcolumns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1ColumnSchema.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
