// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_protection_policy_criteria_matching_condition_label_condition.dart';

class const AutoProtectionPolicyCriteriaMatchingCondition({
  /// A condition that matches resources based on their labels.
  /// Structure is documented below.
  final pulumi.Input<
    AutoProtectionPolicyCriteriaMatchingConditionLabelCondition?
  >?
  labelCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AutoProtectionPolicyCriteriaMatchingConditionLabelCondition,
            Map<String, dynamic>
          >(labelCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelCondition: pulumi.decodeOptionalObjectInput(
        map['labelCondition'],
        AutoProtectionPolicyCriteriaMatchingConditionLabelCondition.fromMap,
      ),
    );
  }
}
