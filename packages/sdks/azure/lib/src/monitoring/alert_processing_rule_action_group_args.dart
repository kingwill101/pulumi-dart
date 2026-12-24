// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_action_group_condition.dart';
import 'alert_processing_rule_action_group_schedule.dart';

/// {@template pulumi_monitoring_alert_processing_rule_action_group_alert_processing_rule_action_group_args_doc}
/// The set of arguments for AlertProcessingRuleActionGroup.
/// {@endtemplate}
/// {@macro pulumi_monitoring_alert_processing_rule_action_group_alert_processing_rule_action_group_args_doc}
class const AlertProcessingRuleActionGroupArgs({
  /// Specifies a list of Action Group IDs.
  required final pulumi.Input<List<String>> addActionGroupIds,

  /// A `condition` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupCondition?>? condition,

  /// Specifies a description for the Alert Processing Rule.
  final pulumi.Input<String?>? description,

  /// Should the Alert Processing Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this Alert Processing Rule. Changing this forces a new Alert Processing Rule to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Alert Processing Rule should exist. Changing this forces a new Alert Processing Rule to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `schedule` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupSchedule?>? schedule,

  /// A list of resource IDs which will be the target of alert processing rule.
  required final pulumi.Input<List<String>> scopes,

  /// A mapping of tags which should be assigned to the Alert Processing Rule.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addActionGroupIds': addActionGroupIds,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'description': ?description,
      'enabled': ?enabled,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scopes': scopes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addActionGroupIds: pulumi.decodeInput(
        map['addActionGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AlertProcessingRuleActionGroupCondition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        AlertProcessingRuleActionGroupSchedule.fromMap,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
