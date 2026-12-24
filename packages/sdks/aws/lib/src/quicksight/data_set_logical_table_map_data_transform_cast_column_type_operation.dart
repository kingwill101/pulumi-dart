// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapDataTransformCastColumnTypeOperation({
  /// Column name.
  required final pulumi.Input<String> columnName,

  /// When casting a column from string to datetime type, you can supply a string in a format supported by Amazon QuickSight to denote the source data format.
  final pulumi.Input<String?>? format,

  /// New column data type. Valid values are `STRING`, `INTEGER`, `DECIMAL`, `DATETIME`.
  required final pulumi.Input<String> newColumnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'format': ?format,
      'newColumnType': newColumnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      newColumnType: pulumi.decodeInput(
        map['newColumnType'],
        pulumi.decodeString,
      ),
    );
  }
}
