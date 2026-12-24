// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRulePropertyArrayChangedValuesConditionResponse({
  final pulumi.Input<String?>? arrayType,
  final pulumi.Input<String?>? changeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayType': ?arrayType,
      'changeType': ?changeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayType: pulumi.decodeOptionalInput(
        map['arrayType'],
        pulumi.decodeString,
      ),
      changeType: pulumi.decodeOptionalInput(
        map['changeType'],
        pulumi.decodeString,
      ),
    );
  }
}
