// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_schedule_create_rule_scripts.dart';

class const LifecyclePolicyPolicyDetailsScheduleCreateRule({
  /// The schedule, as a Cron expression. The schedule interval must be between 1 hour and 1 year. Conflicts with `interval`, `intervalUnit`, and `times`. For details on valid Cron expressions, see [here](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-scheduled-rule-pattern.html#eb-cron-expressions).
  final pulumi.Input<String?>? cronExpression,
  final pulumi.Input<int?>? interval,
  final pulumi.Input<String?>? intervalUnit,

  /// Specifies the destination for snapshots created by the policy. To create snapshots in the same Region as the source resource, specify `CLOUD`. To create snapshots on the same Outpost as the source resource, specify `OUTPOST_LOCAL`. If you omit this parameter, `CLOUD` is used by default. If the policy targets resources in an AWS Region, then you must create snapshots in the same Region as the source resource. If the policy targets resources on an Outpost, then you can create snapshots on the same Outpost as the source resource, or in the Region of that Outpost. Valid values are `CLOUD` and `OUTPOST_LOCAL`.
  final pulumi.Input<String?>? location,

  /// Specifies pre and/or post scripts for a snapshot lifecycle policy that targets instances. Valid only when `resourceType` is INSTANCE. See the `scripts` configuration block.
  final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleCreateRuleScripts?>?
  scripts,

  /// A list of times in 24 hour clock format that sets when the lifecycle policy should be evaluated. Max of 1. Conflicts with `cronExpression`. Must be set if `interval` is set.
  final pulumi.Input<String?>? times,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronExpression': ?cronExpression,
      'interval': ?interval,
      'intervalUnit': ?intervalUnit,
      'location': ?location,
      'scripts':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleCreateRuleScripts,
            Map<String, dynamic>
          >(scripts, (value) => value.toMap()),
      'times': ?times,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronExpression: pulumi.decodeOptionalInput(
        map['cronExpression'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      intervalUnit: pulumi.decodeOptionalInput(
        map['intervalUnit'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      scripts: pulumi.decodeOptionalObjectInput(
        map['scripts'],
        LifecyclePolicyPolicyDetailsScheduleCreateRuleScripts.fromMap,
      ),
      times: pulumi.decodeOptionalInput(map['times'], pulumi.decodeString),
    );
  }
}
