// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'targets_present_condition_response.dart';

/// `AutomationRuleCondition` contains conditions relevant to an `Automation` rule.
class const AutomationRuleConditionResponse({
  /// Optional. Details around targets enumerated in the rule.
  required final pulumi.Input<TargetsPresentConditionResponse>
  targetsPresentCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetsPresentCondition':
          pulumi.Input.mapInputValue<
            TargetsPresentConditionResponse,
            Map<String, dynamic>
          >(targetsPresentCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetsPresentCondition: pulumi.decodeObjectInput(
        map['targetsPresentCondition'],
        TargetsPresentConditionResponse.fromMap,
      ),
    );
  }
}
