// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of a column within a schema. Columns could be nested inside other columns.
class const GoogleCloudDatacatalogV1beta1ColumnSchemaResponse({
  /// Name of the column.
  required final pulumi.Input<String> column,

  /// Optional. Description of the column. Default value is an empty string.
  required final pulumi.Input<String> description,

  /// Optional. A column's mode indicates whether the values in this column are required, nullable, etc. Only `NULLABLE`, `REQUIRED` and `REPEATED` are supported. Default mode is `NULLABLE`.
  required final pulumi.Input<String> mode,

  /// Optional. Schema of sub-columns. A column can have zero or more sub-columns.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1beta1ColumnSchemaResponse>
  >
  subcolumns,

  /// Type of the column.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'description': description,
      'mode': mode,
      'subcolumns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1beta1ColumnSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            subcolumns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1beta1ColumnSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      subcolumns: pulumi.decodeInput(
        map['subcolumns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1beta1ColumnSchemaResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
