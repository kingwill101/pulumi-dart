// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapDataTransformFilterOperation({
  /// Expression that must evaluate to a Boolean value. Rows for which the expression evaluates to true are kept in the dataset.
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
