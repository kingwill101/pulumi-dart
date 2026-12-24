// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_column_schema_looker_column_spec_response.dart';

/// A column within a schema. Columns can be nested inside other columns.
class const GoogleCloudDatacatalogV1ColumnSchemaResponse({
  /// Name of the column. Must be a UTF-8 string without dots (.). The maximum size is 64 bytes.
  required final pulumi.Input<String> column,

  /// Optional. Default value for the column.
  required final pulumi.Input<String> defaultValue,

  /// Optional. Description of the column. Default value is an empty string. The description must be a UTF-8 string with the maximum size of 2000 bytes.
  required final pulumi.Input<String> description,

  /// Optional. Garbage collection policy for the column or column family. Applies to systems like Cloud Bigtable.
  required final pulumi.Input<String> gcRule,

  /// Optional. Most important inclusion of this column.
  required final pulumi.Input<String> highestIndexingType,

  /// Looker specific column info of this column.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecResponse
  >
  lookerColumnSpec,

  /// Optional. A column's mode indicates whether values in this column are required, nullable, or repeated. Only `NULLABLE`, `REQUIRED`, and `REPEATED` values are supported. Default mode is `NULLABLE`.
  required final pulumi.Input<String> mode,

  /// Optional. Ordinal position
  required final pulumi.Input<int> ordinalPosition,

  /// Optional. Schema of sub-columns. A column can have zero or more sub-columns.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1ColumnSchemaResponse>
  >
  subcolumns,

  /// Type of the column. Must be a UTF-8 string with the maximum size of 128 bytes.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'defaultValue': defaultValue,
      'description': description,
      'gcRule': gcRule,
      'highestIndexingType': highestIndexingType,
      'lookerColumnSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecResponse,
            Map<String, dynamic>
          >(lookerColumnSpec, (value) => value.toMap()),
      'mode': mode,
      'ordinalPosition': ordinalPosition,
      'subcolumns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1ColumnSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            subcolumns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1ColumnSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      gcRule: pulumi.decodeInput(map['gcRule'], pulumi.decodeString),
      highestIndexingType: pulumi.decodeInput(
        map['highestIndexingType'],
        pulumi.decodeString,
      ),
      lookerColumnSpec: pulumi.decodeObjectInput(
        map['lookerColumnSpec'],
        GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecResponse.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      ordinalPosition: pulumi.decodeInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
      subcolumns: pulumi.decodeInput(
        map['subcolumns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1ColumnSchemaResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
