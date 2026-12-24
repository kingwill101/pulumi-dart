// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The name value tuple for this variable value column.
class const PolicyVariableValueColumnValueResponse({
  /// Column name for the variable value
  required final pulumi.Input<String> columnName,

  /// Column value for the variable value; this can be an integer, double, boolean, null or a string.
  required final pulumi.Input<dynamic> columnValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'columnValue': columnValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      columnValue: pulumi.decodeInput(map['columnValue'], (value) => value),
    );
  }
}
