// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_action_hub_instance_action_last_execution.dart';

class const PluginInstanceActionHubInstanceAction({
  /// The current state of the execution.
  /// Possible values:
  /// CURRENT_EXECUTION_STATE_UNSPECIFIED
  /// RUNNING
  /// NOT_RUNNING
  final pulumi.Input<String?>? currentExecutionState,

  /// The result of the last execution of the plugin instance.
  final pulumi.Input<List<PluginInstanceActionHubInstanceActionLastExecution>?>?
  lastExecutions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentExecutionState': ?currentExecutionState,
      'lastExecutions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginInstanceActionHubInstanceActionLastExecution>,
            List<Map<String, dynamic>>
          >(
            lastExecutions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginInstanceActionHubInstanceActionLastExecution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentExecutionState: pulumi.decodeOptionalInput(
        map['currentExecutionState'],
        pulumi.decodeString,
      ),
      lastExecutions: pulumi.decodeOptionalInput(
        map['lastExecutions'],
        (value) => pulumi.decodeObjectList(
          value,
          PluginInstanceActionHubInstanceActionLastExecution.fromMap,
        ),
      ),
    );
  }
}
