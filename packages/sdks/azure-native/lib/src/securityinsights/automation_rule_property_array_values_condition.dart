// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an automation rule condition on array properties.
class const AutomationRulePropertyArrayValuesCondition({
  /// Describes an array condition evaluation type.
  final pulumi.Input<dynamic>? arrayConditionType,

  /// Describes an array condition evaluated array type.
  final pulumi.Input<dynamic>? arrayType,
  final pulumi.Input<List<dynamic>?>? itemConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayConditionType': ?arrayConditionType,
      'arrayType': ?arrayType,
      'itemConditions': ?itemConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayConditionType: pulumi.decodeOptionalInput(
        map['arrayConditionType'],
        (value) => value,
      ),
      arrayType: pulumi.decodeOptionalInput(map['arrayType'], (value) => value),
      itemConditions: pulumi.decodeOptionalInput(
        map['itemConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
