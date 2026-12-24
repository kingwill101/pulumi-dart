// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_policy_rule_rollout_restriction.dart';

class const DeployPolicyRule({
  /// Rollout restrictions.
  /// Structure is documented below.
  final pulumi.Input<DeployPolicyRuleRolloutRestriction?>? rolloutRestriction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rolloutRestriction':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicyRuleRolloutRestriction,
            Map<String, dynamic>
          >(rolloutRestriction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rolloutRestriction: pulumi.decodeOptionalObjectInput(
        map['rolloutRestriction'],
        DeployPolicyRuleRolloutRestriction.fromMap,
      ),
    );
  }
}
