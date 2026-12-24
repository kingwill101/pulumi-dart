// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentRemoteDialogflowAgent({
  /// The
  /// [Dialogflow](https://cloud.google.com/dialogflow/cx/docs/concept/console-conversational-agents
  /// agent resource name.
  /// Format: `projects/{project}/locations/{location}/agents/{agent}`
  required final pulumi.Input<String> agent,

  /// The environment ID of the Dialogflow agent be used for the agent
  /// execution. If not specified, the draft environment will be used.
  final pulumi.Input<String?>? environmentId,

  /// The flow ID of the flow in the Dialogflow agent.
  required final pulumi.Input<String> flowId,

  /// The mapping of the app variables names to the Dialogflow session
  /// parameters names to be sent to the Dialogflow agent as input.
  final pulumi.Input<Map<String, String>?>? inputVariableMapping,

  /// The name of the variable that contains the language code to be used for
  /// the Dialogflow session. If unspecified, the default language code of the
  /// Dialogflow agent will be used.
  final pulumi.Input<String?>? languageCodeVariable,

  /// The mapping of the Dialogflow session parameters names to the app
  /// variables names to be sent back to the CES agent after the Dialogflow
  /// agent execution ends.
  final pulumi.Input<Map<String, String>?>? outputVariableMapping,

  /// Indicates whether to respect the message-level interruption settings configured in the Dialogflow agent. * If false: all response messages from the Dialogflow agent follow the app-level barge-in settings. * If true: only response messages with [`allowPlaybackInterruption`](https://docs.cloud.google.com/dialogflow/cx/docs/reference/rpc/google.cloud.dialogflow.cx.v3#text) set to true will be interruptable, all other messages follow the app-level barge-in settings.
  final pulumi.Input<bool?>? respectResponseInterruptionSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agent': agent,
      'environmentId': ?environmentId,
      'flowId': flowId,
      'inputVariableMapping': ?inputVariableMapping,
      'languageCodeVariable': ?languageCodeVariable,
      'outputVariableMapping': ?outputVariableMapping,
      'respectResponseInterruptionSettings':
          ?respectResponseInterruptionSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeInput(map['agent'], pulumi.decodeString),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      flowId: pulumi.decodeInput(map['flowId'], pulumi.decodeString),
      inputVariableMapping: pulumi.decodeOptionalInput(
        map['inputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      languageCodeVariable: pulumi.decodeOptionalInput(
        map['languageCodeVariable'],
        pulumi.decodeString,
      ),
      outputVariableMapping: pulumi.decodeOptionalInput(
        map['outputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      respectResponseInterruptionSettings: pulumi.decodeOptionalInput(
        map['respectResponseInterruptionSettings'],
        pulumi.decodeBool,
      ),
    );
  }
}
