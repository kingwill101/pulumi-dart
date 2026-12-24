// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_test_case_last_test_result_conversation_turn_virtual_agent_output_current_page.dart';
import 'cx_test_case_last_test_result_conversation_turn_virtual_agent_output_difference.dart';
import 'cx_test_case_last_test_result_conversation_turn_virtual_agent_output_status.dart';
import 'cx_test_case_last_test_result_conversation_turn_virtual_agent_output_text_response.dart';
import 'cx_test_case_last_test_result_conversation_turn_virtual_agent_output_triggered_intent.dart';

class const CxTestCaseLastTestResultConversationTurnVirtualAgentOutput({
  /// The [Page](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.flows.pages#Page) on which the utterance was spoken.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnVirtualAgentOutputCurrentPage?
  >?
  currentPage,

  /// The list of differences between the original run and the replay for this output, if any.
  /// Structure is documented below.
  final pulumi.Input<
    List<CxTestCaseLastTestResultConversationTurnVirtualAgentOutputDifference>?
  >?
  differences,

  /// The session parameters available to the bot at this point.
  final pulumi.Input<String?>? sessionParameters,

  /// Response error from the agent in the test result. If set, other output is empty.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnVirtualAgentOutputStatus?
  >?
  status,

  /// The text responses from the agent for the turn.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTextResponse
    >?
  >?
  textResponses,

  /// The [Intent](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.intents#Intent) that triggered the response.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTriggeredIntent?
  >?
  triggeredIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentPage':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnVirtualAgentOutputCurrentPage,
            Map<String, dynamic>
          >(currentPage, (value) => value.toMap()),
      'differences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxTestCaseLastTestResultConversationTurnVirtualAgentOutputDifference
            >,
            List<Map<String, dynamic>>
          >(
            differences,
            (value) =>
                pulumi.Input.encodeList<
                  CxTestCaseLastTestResultConversationTurnVirtualAgentOutputDifference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionParameters': ?sessionParameters,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnVirtualAgentOutputStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'textResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTextResponse
            >,
            List<Map<String, dynamic>>
          >(
            textResponses,
            (value) =>
                pulumi.Input.encodeList<
                  CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTextResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggeredIntent':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTriggeredIntent,
            Map<String, dynamic>
          >(triggeredIntent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentPage: pulumi.decodeOptionalObjectInput(
        map['currentPage'],
        CxTestCaseLastTestResultConversationTurnVirtualAgentOutputCurrentPage
            .fromMap,
      ),
      differences: pulumi.decodeOptionalInput(
        map['differences'],
        (value) => pulumi.decodeObjectList(
          value,
          CxTestCaseLastTestResultConversationTurnVirtualAgentOutputDifference
              .fromMap,
        ),
      ),
      sessionParameters: pulumi.decodeOptionalInput(
        map['sessionParameters'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        CxTestCaseLastTestResultConversationTurnVirtualAgentOutputStatus
            .fromMap,
      ),
      textResponses: pulumi.decodeOptionalInput(
        map['textResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTextResponse
              .fromMap,
        ),
      ),
      triggeredIntent: pulumi.decodeOptionalObjectInput(
        map['triggeredIntent'],
        CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTriggeredIntent
            .fromMap,
      ),
    );
  }
}
