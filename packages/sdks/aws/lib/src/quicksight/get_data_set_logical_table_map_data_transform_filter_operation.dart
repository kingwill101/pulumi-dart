// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetLogicalTableMapDataTransformFilterOperation({
  required final pulumi.Input<String> conditionExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'conditionExpression': conditionExpression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionExpression: pulumi.decodeInput(
        map['conditionExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
