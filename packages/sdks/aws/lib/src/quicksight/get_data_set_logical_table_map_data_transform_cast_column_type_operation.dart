// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetLogicalTableMapDataTransformCastColumnTypeOperation({
  required final pulumi.Input<String> columnName,
  required final pulumi.Input<String> format,
  required final pulumi.Input<String> newColumnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'format': format,
      'newColumnType': newColumnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      newColumnType: pulumi.decodeInput(
        map['newColumnType'],
        pulumi.decodeString,
      ),
    );
  }
}
