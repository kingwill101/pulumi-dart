// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_conversation_turn_user_input_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_conversation_turn_virtual_agent_output_response.dart';

/// One interaction between a human and virtual agent. The human provides some input and the virtual agent provides a response.
class const GoogleCloudDialogflowCxV3beta1ConversationTurnResponse({
  /// The user input.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1ConversationTurnUserInputResponse
  >
  userInput,

  /// The virtual agent output.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1ConversationTurnVirtualAgentOutputResponse
  >
  virtualAgentOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userInput':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1ConversationTurnUserInputResponse,
            Map<String, dynamic>
          >(userInput, (value) => value.toMap()),
      'virtualAgentOutput':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1ConversationTurnVirtualAgentOutputResponse,
            Map<String, dynamic>
          >(virtualAgentOutput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userInput: pulumi.decodeObjectInput(
        map['userInput'],
        GoogleCloudDialogflowCxV3beta1ConversationTurnUserInputResponse.fromMap,
      ),
      virtualAgentOutput: pulumi.decodeObjectInput(
        map['virtualAgentOutput'],
        GoogleCloudDialogflowCxV3beta1ConversationTurnVirtualAgentOutputResponse
            .fromMap,
      ),
    );
  }
}
