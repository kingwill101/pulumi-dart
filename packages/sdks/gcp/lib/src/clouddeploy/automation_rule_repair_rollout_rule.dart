// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_repair_rollout_rule_repair_phase.dart';

class const AutomationRuleRepairRolloutRule({
  /// Required. ID of the rule. This id must be unique in the `Automation` resource to which this rule belongs. The format is `a-z{0,62}`.
  required final pulumi.Input<String> id,

  /// Optional. Jobs to repair. Proceeds only after job name matched any one in the list, or for all jobs if unspecified or empty. The phase that includes the job must match the phase ID specified in sourcePhase. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: ^a-z?$.
  final pulumi.Input<List<String>?>? jobs,

  /// Optional. Phases within which jobs are subject to automatic repair actions on failure. Proceeds only after phase name matched any one in the list, or for all phases if unspecified. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: ^a-z?$.
  final pulumi.Input<List<String>?>? phases,

  /// Optional. Proceeds only after phase name matched any one in the list. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^a-z?$`.
  /// Structure is documented below.
  final pulumi.Input<List<AutomationRuleRepairRolloutRuleRepairPhase>?>?
  repairPhases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'jobs': ?jobs,
      'phases': ?phases,
      'repairPhases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleRepairRolloutRuleRepairPhase>,
            List<Map<String, dynamic>>
          >(
            repairPhases,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleRepairRolloutRuleRepairPhase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jobs: pulumi.decodeOptionalInput(
        map['jobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      phases: pulumi.decodeOptionalInput(
        map['phases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      repairPhases: pulumi.decodeOptionalInput(
        map['repairPhases'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleRepairRolloutRuleRepairPhase.fromMap,
        ),
      ),
    );
  }
}
