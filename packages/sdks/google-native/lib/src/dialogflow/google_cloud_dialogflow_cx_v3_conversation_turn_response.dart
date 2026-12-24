// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_conversation_turn_user_input_response.dart';
import 'google_cloud_dialogflow_cx_v3_conversation_turn_virtual_agent_output_response.dart';

/// One interaction between a human and virtual agent. The human provides some input and the virtual agent provides a response.
class const GoogleCloudDialogflowCxV3ConversationTurnResponse({
  /// The user input.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3ConversationTurnUserInputResponse
  >
  userInput,

  /// The virtual agent output.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3ConversationTurnVirtualAgentOutputResponse
  >
  virtualAgentOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userInput':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3ConversationTurnUserInputResponse,
            Map<String, dynamic>
          >(userInput, (value) => value.toMap()),
      'virtualAgentOutput':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3ConversationTurnVirtualAgentOutputResponse,
            Map<String, dynamic>
          >(virtualAgentOutput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userInput: pulumi.decodeObjectInput(
        map['userInput'],
        GoogleCloudDialogflowCxV3ConversationTurnUserInputResponse.fromMap,
      ),
      virtualAgentOutput: pulumi.decodeObjectInput(
        map['virtualAgentOutput'],
        GoogleCloudDialogflowCxV3ConversationTurnVirtualAgentOutputResponse
            .fromMap,
      ),
    );
  }
}
