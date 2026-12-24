// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_trigger_condition.dart';

class const PlanTrigger({
  /// Action to trigger. Valid values: `activate`, `deactivate`.
  required final pulumi.Input<String> action,

  /// Conditions that must be met. See `conditions` Block for details.
  final pulumi.Input<List<PlanTriggerCondition>?>? conditions,

  /// Description of the trigger.
  final pulumi.Input<String?>? description,

  /// Minimum delay in minutes between executions.
  required final pulumi.Input<int> minDelayMinutesBetweenExecutions,

  /// Target region for the trigger.
  required final pulumi.Input<String> targetRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanTriggerCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PlanTriggerCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'minDelayMinutesBetweenExecutions': minDelayMinutesBetweenExecutions,
      'targetRegion': targetRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, PlanTriggerCondition.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      minDelayMinutesBetweenExecutions: pulumi.decodeInput(
        map['minDelayMinutesBetweenExecutions'],
        pulumi.decodeInt,
      ),
      targetRegion: pulumi.decodeInput(
        map['targetRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
