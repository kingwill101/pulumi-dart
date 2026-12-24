// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapDataTransformRenameColumnOperation({
  /// Column to be renamed.
  required final pulumi.Input<String> columnName,

  /// New name for the column.
  required final pulumi.Input<String> newColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'newColumnName': newColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      newColumnName: pulumi.decodeInput(
        map['newColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
