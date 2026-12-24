// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_protection_policy_criteria_matching_condition.dart';

class const AutoProtectionPolicyCriteria({
  /// A list of matching conditions that a resource must meet to be protected by the policy.
  /// Currently, only one condition is supported.
  /// Structure is documented below.
  required final pulumi.Input<
    List<AutoProtectionPolicyCriteriaMatchingCondition>
  >
  matchingConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchingConditions':
          pulumi.Input.mapInputValue<
            List<AutoProtectionPolicyCriteriaMatchingCondition>,
            List<Map<String, dynamic>>
          >(
            matchingConditions,
            (value) =>
                pulumi.Input.encodeList<
                  AutoProtectionPolicyCriteriaMatchingCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchingConditions: pulumi.decodeInput(
        map['matchingConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoProtectionPolicyCriteriaMatchingCondition.fromMap,
        ),
      ),
    );
  }
}
