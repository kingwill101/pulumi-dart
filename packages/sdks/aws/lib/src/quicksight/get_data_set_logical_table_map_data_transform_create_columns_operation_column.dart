// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetLogicalTableMapDataTransformCreateColumnsOperationColumn({
  required final pulumi.Input<String> columnId,
  required final pulumi.Input<String> columnName,
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnId': columnId,
      'columnName': columnName,
      'expression': expression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnId: pulumi.decodeInput(map['columnId'], pulumi.decodeString),
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
