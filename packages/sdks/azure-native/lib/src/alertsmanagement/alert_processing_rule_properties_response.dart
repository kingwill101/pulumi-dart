import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_action_groups_response.dart';
import 'condition_alert_processing_rule_by_name_response.dart';
import 'remove_all_action_groups_response.dart';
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

  /// Typed view of [actions].
  pulumi.Output<List<AlertProcessingRulePropertiesResponseActionsUnion>>
  get actionsValue => actions
      .toOutput()
      .apply<List<AlertProcessingRulePropertiesResponseActionsUnion>>(
        (items) => pulumi
            .decodeList<AlertProcessingRulePropertiesResponseActionsUnion>(
              items,
              AlertProcessingRulePropertiesResponseActionsUnion.fromValue,
            ),
      );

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

/// Typed variants selected by the 'actionType' wire property.
sealed class AlertProcessingRulePropertiesResponseActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AlertProcessingRulePropertiesResponseActionsUnion item => item,
    AddActionGroupsResponse item =>
      AlertProcessingRulePropertiesResponseActionsUnionAsAddActionGroupsResponse(
        item,
      ),
    RemoveAllActionGroupsResponse item =>
      AlertProcessingRulePropertiesResponseActionsUnionAsRemoveAllActionGroupsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AlertProcessingRulePropertiesResponseActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AlertProcessingRulePropertiesResponseActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['actionType']) {
    'AddActionGroups' =>
      AlertProcessingRulePropertiesResponseActionsUnionAsAddActionGroupsResponse(
        AddActionGroupsResponse.fromMap(map),
      ),
    'RemoveAllActionGroups' =>
      AlertProcessingRulePropertiesResponseActionsUnionAsRemoveAllActionGroupsResponse(
        RemoveAllActionGroupsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AlertProcessingRulePropertiesResponseActionsUnion discriminator',
    ),
  };
}

final class const AlertProcessingRulePropertiesResponseActionsUnionAsAddActionGroupsResponse(
  final AddActionGroupsResponse value,
) extends AlertProcessingRulePropertiesResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'AddActionGroups',
    ...value.toMap(),
  };
}

final class const AlertProcessingRulePropertiesResponseActionsUnionAsRemoveAllActionGroupsResponse(
  final RemoveAllActionGroupsResponse value,
) extends AlertProcessingRulePropertiesResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'RemoveAllActionGroups',
    ...value.toMap(),
  };
}
