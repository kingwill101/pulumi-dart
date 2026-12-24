// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRulePropertyArrayChangedValuesCondition({
  final pulumi.Input<dynamic>? arrayType,
  final pulumi.Input<dynamic>? changeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayType': ?arrayType,
      'changeType': ?changeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayType: pulumi.decodeOptionalInput(map['arrayType'], (value) => value),
      changeType: pulumi.decodeOptionalInput(
        map['changeType'],
        (value) => value,
      ),
    );
  }
}
