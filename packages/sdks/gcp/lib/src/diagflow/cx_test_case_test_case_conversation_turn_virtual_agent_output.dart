// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_test_case_test_case_conversation_turn_virtual_agent_output_current_page.dart';
import 'cx_test_case_test_case_conversation_turn_virtual_agent_output_text_response.dart';
import 'cx_test_case_test_case_conversation_turn_virtual_agent_output_triggered_intent.dart';

class const CxTestCaseTestCaseConversationTurnVirtualAgentOutput({
  /// The [Page](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.flows.pages#Page) on which the utterance was spoken.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseTestCaseConversationTurnVirtualAgentOutputCurrentPage?
  >?
  currentPage,

  /// The session parameters available to the bot at this point.
  final pulumi.Input<String?>? sessionParameters,

  /// The text responses from the agent for the turn.
  /// Structure is documented below.
  final pulumi.Input<
    List<CxTestCaseTestCaseConversationTurnVirtualAgentOutputTextResponse>?
  >?
  textResponses,

  /// The [Intent](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.intents#Intent) that triggered the response.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseTestCaseConversationTurnVirtualAgentOutputTriggeredIntent?
  >?
  triggeredIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentPage':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseTestCaseConversationTurnVirtualAgentOutputCurrentPage,
            Map<String, dynamic>
          >(currentPage, (value) => value.toMap()),
      'sessionParameters': ?sessionParameters,
      'textResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxTestCaseTestCaseConversationTurnVirtualAgentOutputTextResponse
            >,
            List<Map<String, dynamic>>
          >(
            textResponses,
            (value) =>
                pulumi.Input.encodeList<
                  CxTestCaseTestCaseConversationTurnVirtualAgentOutputTextResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggeredIntent':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseTestCaseConversationTurnVirtualAgentOutputTriggeredIntent,
            Map<String, dynamic>
          >(triggeredIntent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentPage: pulumi.decodeOptionalObjectInput(
        map['currentPage'],
        CxTestCaseTestCaseConversationTurnVirtualAgentOutputCurrentPage.fromMap,
      ),
      sessionParameters: pulumi.decodeOptionalInput(
        map['sessionParameters'],
        pulumi.decodeString,
      ),
      textResponses: pulumi.decodeOptionalInput(
        map['textResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          CxTestCaseTestCaseConversationTurnVirtualAgentOutputTextResponse
              .fromMap,
        ),
      ),
      triggeredIntent: pulumi.decodeOptionalObjectInput(
        map['triggeredIntent'],
        CxTestCaseTestCaseConversationTurnVirtualAgentOutputTriggeredIntent
            .fromMap,
      ),
    );
  }
}
