// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_policy_rule_rollout_restriction_time_windows.dart';

class const DeployPolicyRuleRolloutRestriction({
  /// Rollout actions to be restricted as part of the policy. If left empty, all actions will be restricted.
  /// Each value may be one of: `ADVANCE`, `APPROVE`, `CANCEL`, `CREATE`, `IGNORE_JOB`, `RETRY_JOB`, `ROLLBACK`, `TERMINATE_JOBRUN`.
  final pulumi.Input<List<String>?>? actions,

  /// ID of the rule. This id must be unique in the `DeployPolicy` resource to which this rule belongs. The format is `a-z{0,62}`.
  required final pulumi.Input<String> id,

  /// What invoked the action. If left empty, all invoker types will be restricted.
  /// Each value may be one of: `USER`, `DEPLOY_AUTOMATION`.
  final pulumi.Input<List<String>?>? invokers,

  /// Time window within which actions are restricted.
  /// Structure is documented below.
  final pulumi.Input<DeployPolicyRuleRolloutRestrictionTimeWindows?>?
  timeWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'id': id,
      'invokers': ?invokers,
      'timeWindows':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicyRuleRolloutRestrictionTimeWindows,
            Map<String, dynamic>
          >(timeWindows, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      invokers: pulumi.decodeOptionalInput(
        map['invokers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeWindows: pulumi.decodeOptionalObjectInput(
        map['timeWindows'],
        DeployPolicyRuleRolloutRestrictionTimeWindows.fromMap,
      ),
    );
  }
}
