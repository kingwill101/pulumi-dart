// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_condition_response.dart';
import 'repair_mode_response.dart';

/// The `RepairRolloutRule` automation rule will automatically repair a failed `Rollout`.
class const RepairRolloutRuleResponse({
  /// Information around the state of the 'Automation' rule.
  required final pulumi.Input<AutomationRuleConditionResponse> condition,

  /// Optional. Jobs to repair. Proceeds only after job name matched any one in the list, or for all jobs if unspecified or empty. The phase that includes the job must match the phase ID specified in `source_phase`. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  required final pulumi.Input<List<String>> jobs,

  /// Defines the types of automatic repair actions for failed jobs.
  required final pulumi.Input<List<RepairModeResponse>> repairModes,

  /// Optional. Phases within which jobs are subject to automatic repair actions on failure. Proceeds only after phase name matched any one in the list, or for all phases if unspecified. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  required final pulumi.Input<List<String>> sourcePhases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            AutomationRuleConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'jobs': jobs,
      'repairModes':
          pulumi.Input.mapInputValue<
            List<RepairModeResponse>,
            List<Map<String, dynamic>>
          >(
            repairModes,
            (value) =>
                pulumi.Input.encodeList<
                  RepairModeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePhases': sourcePhases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        AutomationRuleConditionResponse.fromMap,
      ),
      jobs: pulumi.decodeInput(
        map['jobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      repairModes: pulumi.decodeInput(
        map['repairModes'],
        (value) => pulumi.decodeObjectList(value, RepairModeResponse.fromMap),
      ),
      sourcePhases: pulumi.decodeInput(
        map['sourcePhases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
