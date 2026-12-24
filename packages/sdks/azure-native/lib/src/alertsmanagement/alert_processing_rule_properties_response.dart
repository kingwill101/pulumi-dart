// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_alert_processing_rule_by_name_response.dart';
import 'schedule_response.dart';

/// Alert processing rule properties defining scopes, conditions and scheduling logic for alert processing rule.
class AlertProcessingRulePropertiesResponse {
  /// Actions to be applied.
  final pulumi.Input<List<dynamic>> actions;

  /// Conditions on which alerts will be filtered.
  final pulumi.Input<List<ConditionAlertProcessingRuleByNameResponse>?>?
  conditions;

  /// Actions to be applied.Description of alert processing rule.
  final pulumi.Input<String?>? description;

  /// Indicates if the given alert processing rule is enabled or disabled.
  final pulumi.Input<bool?>? enabled;

  /// Scheduling for alert processing rule.
  final pulumi.Input<ScheduleResponse?>? schedule;

  /// Scopes on which alert processing rule will apply.
  final pulumi.Input<List<String>> scopes;

  /// Creates a new [AlertProcessingRulePropertiesResponse].
  /// [actions] Actions to be applied.
  /// [conditions] Conditions on which alerts will be filtered.
  /// [description] Actions to be applied.Description of alert processing rule.
  /// [enabled] Indicates if the given alert processing rule is enabled or disabled.
  /// [schedule] Scheduling for alert processing rule.
  /// [scopes] Scopes on which alert processing rule will apply.
  new({
    required this.actions,
    this.conditions,
    this.description,
    pulumi.Input<bool?>? enabled,
    this.schedule,
    required this.scopes,
  }) : enabled = enabled ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionAlertProcessingRuleByNameResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionAlertProcessingRuleByNameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'enabled': ?enabled,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionAlertProcessingRuleByNameResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ScheduleResponse.fromMap,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
