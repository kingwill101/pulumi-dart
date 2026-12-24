// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalVmExtensionPolicyRolloutOperationRolloutInput({
  /// Specifies the behavior of the rollout if a conflict is detected.
  final pulumi.Input<String?>? conflictBehavior,

  /// The name of the rollout plan.
  final pulumi.Input<String?>? name,

  /// Specifies the predefined rollout plan for the policy.
  final pulumi.Input<String?>? predefinedRolloutPlan,

  /// The UUID that identifies a policy rollout retry attempt. It should only be set when retrying an existing rollout. Updating this field along with other policy fields (description, extension_policies, instance_selectors, priority) in the same plan will return an error.
  ///
  /// &lt;a name="nestedRolloutOperationRolloutStatus"&gt;&lt;/a&gt;The `rolloutStatus` block contains:
  final pulumi.Input<String?>? retryUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictBehavior': ?conflictBehavior,
      'name': ?name,
      'predefinedRolloutPlan': ?predefinedRolloutPlan,
      'retryUuid': ?retryUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictBehavior: pulumi.decodeOptionalInput(
        map['conflictBehavior'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      predefinedRolloutPlan: pulumi.decodeOptionalInput(
        map['predefinedRolloutPlan'],
        pulumi.decodeString,
      ),
      retryUuid: pulumi.decodeOptionalInput(
        map['retryUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
