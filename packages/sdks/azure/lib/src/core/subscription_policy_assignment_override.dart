// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_policy_assignment_override_selector.dart';

class const SubscriptionPolicyAssignmentOverride({
  /// One or more `overrideSelector` block as defined below.
  final pulumi.Input<List<SubscriptionPolicyAssignmentOverrideSelector>?>?
  selectors,

  /// Specifies the value to override the policy property. Possible values for `policyEffect` override listed [policy effects](https://learn.microsoft.com/en-us/azure/governance/policy/concepts/effects).
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionPolicyAssignmentOverrideSelector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionPolicyAssignmentOverrideSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionPolicyAssignmentOverrideSelector.fromMap,
        ),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
