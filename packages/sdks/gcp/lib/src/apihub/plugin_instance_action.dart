// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_action_curation_config.dart';
import 'plugin_instance_action_hub_instance_action.dart';

class const PluginInstanceAction({
  /// This should map to one of the action id specified
  /// in actionsConfig in the plugin.
  required final pulumi.Input<String> actionId,

  /// The curation information for this plugin instance.
  /// Structure is documented below.
  final pulumi.Input<PluginInstanceActionCurationConfig?>? curationConfig,

  /// (Output)
  /// The execution status for the plugin instance.
  /// Structure is documented below.
  final pulumi.Input<List<PluginInstanceActionHubInstanceAction>?>?
  hubInstanceActions,

  /// The schedule for this plugin instance action. This can only be set if the
  /// plugin supports API_HUB_SCHEDULE_TRIGGER mode for this action.
  final pulumi.Input<String?>? scheduleCronExpression,

  /// The time zone for the schedule cron expression. If not provided, UTC will
  /// be used.
  ///
  ///
  /// &lt;a name="nestedActionsHubInstanceAction"&gt;&lt;/a&gt;The `hubInstanceAction` block contains:
  final pulumi.Input<String?>? scheduleTimeZone,

  /// (Output)
  /// The current state of the plugin action in the plugin instance.
  /// Possible values:
  /// STATE_UNSPECIFIED
  /// ENABLED
  /// DISABLED
  /// ENABLING
  /// DISABLING
  /// ERROR
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionId': actionId,
      'curationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PluginInstanceActionCurationConfig,
            Map<String, dynamic>
          >(curationConfig, (value) => value.toMap()),
      'hubInstanceActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginInstanceActionHubInstanceAction>,
            List<Map<String, dynamic>>
          >(
            hubInstanceActions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginInstanceActionHubInstanceAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scheduleCronExpression': ?scheduleCronExpression,
      'scheduleTimeZone': ?scheduleTimeZone,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionId: pulumi.decodeInput(map['actionId'], pulumi.decodeString),
      curationConfig: pulumi.decodeOptionalObjectInput(
        map['curationConfig'],
        PluginInstanceActionCurationConfig.fromMap,
      ),
      hubInstanceActions: pulumi.decodeOptionalInput(
        map['hubInstanceActions'],
        (value) => pulumi.decodeObjectList(
          value,
          PluginInstanceActionHubInstanceAction.fromMap,
        ),
      ),
      scheduleCronExpression: pulumi.decodeOptionalInput(
        map['scheduleCronExpression'],
        pulumi.decodeString,
      ),
      scheduleTimeZone: pulumi.decodeOptionalInput(
        map['scheduleTimeZone'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
