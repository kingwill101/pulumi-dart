// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DTO object representing index column
class IndexColumn {
  /// Specifies the column name
  final pulumi.Input<String?>? columnName;

  /// Specifies the data type
  final pulumi.Input<dynamic>? dataType;

  /// Creates a new [IndexColumn].
  /// [columnName] Specifies the column name
  /// [dataType] Specifies the data type
  new({this.columnName, pulumi.Input<dynamic>? dataType})
    : dataType = dataType ?? pulumi.Input.fromValue('String');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columnName': ?columnName, 'dataType': ?dataType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeOptionalInput(
        map['columnName'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(map['dataType'], (value) => value),
    );
  }
}
