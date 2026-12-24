// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAgentRemoteDialogflowAgent({
  /// (Output)
  /// The name of the agent to transfer the conversation to. The agent must be
  /// in the same app as the current agent.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  final pulumi.Input<String?>? agent,

  /// (Output)
  /// The environment ID of the Dialogflow agent be used for the agent
  /// execution. If not specified, the draft environment will be used.
  final pulumi.Input<String?>? environmentId,

  /// (Output)
  /// The flow ID of the flow in the Dialogflow agent.
  final pulumi.Input<String?>? flowId,

  /// (Output)
  /// The mapping of the app variables names to the Dialogflow session
  /// parameters names to be sent to the Dialogflow agent as input.
  final pulumi.Input<Map<String, String>?>? inputVariableMapping,

  /// (Output)
  /// The name of the variable that contains the language code to be used for
  /// the Dialogflow session.
  final pulumi.Input<String?>? languageCodeVariable,

  /// (Output)
  /// The mapping of the Dialogflow session parameters names to the app
  /// variables names to be sent back to the CES agent after the Dialogflow
  /// agent execution ends.
  final pulumi.Input<Map<String, String>?>? outputVariableMapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agent': ?agent,
      'environmentId': ?environmentId,
      'flowId': ?flowId,
      'inputVariableMapping': ?inputVariableMapping,
      'languageCodeVariable': ?languageCodeVariable,
      'outputVariableMapping': ?outputVariableMapping,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeOptionalInput(map['agent'], pulumi.decodeString),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      flowId: pulumi.decodeOptionalInput(map['flowId'], pulumi.decodeString),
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
    );
  }
}
