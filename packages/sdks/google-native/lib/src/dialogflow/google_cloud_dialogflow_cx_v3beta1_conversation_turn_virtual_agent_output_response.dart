// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_intent_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_page_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_response_message_text_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_test_run_difference_response.dart';
import 'google_rpc_status_response_dialogflow_v3beta1.dart';

/// The output from the virtual agent.
class const GoogleCloudDialogflowCxV3beta1ConversationTurnVirtualAgentOutputResponse({
  /// The Page on which the utterance was spoken. Only name and displayName will be set.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1PageResponse>
  currentPage,

  /// Input only. The diagnostic info output for the turn. Required to calculate the testing coverage.
  required final pulumi.Input<Map<String, String>> diagnosticInfo,

  /// If this is part of a result conversation turn, the list of differences between the original run and the replay for this output, if any.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1TestRunDifferenceResponse>
  >
  differences,

  /// The session parameters available to the bot at this point.
  required final pulumi.Input<Map<String, String>> sessionParameters,

  /// Response error from the agent in the test result. If set, other output is empty.
  required final pulumi.Input<GoogleRpcStatusResponseDialogflowV3beta1> status,

  /// The text responses from the agent for the turn.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1ResponseMessageTextResponse>
  >
  textResponses,

  /// The Intent that triggered the response. Only name and displayName will be set.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1IntentResponse>
  triggeredIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentPage':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1PageResponse,
            Map<String, dynamic>
          >(currentPage, (value) => value.toMap()),
      'diagnosticInfo': diagnosticInfo,
      'differences':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1TestRunDifferenceResponse>,
            List<Map<String, dynamic>>
          >(
            differences,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1TestRunDifferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionParameters': sessionParameters,
      'status':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponseDialogflowV3beta1,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'textResponses':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1ResponseMessageTextResponse>,
            List<Map<String, dynamic>>
          >(
            textResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1ResponseMessageTextResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggeredIntent':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1IntentResponse,
            Map<String, dynamic>
          >(triggeredIntent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentPage: pulumi.decodeObjectInput(
        map['currentPage'],
        GoogleCloudDialogflowCxV3beta1PageResponse.fromMap,
      ),
      diagnosticInfo: pulumi.decodeInput(
        map['diagnosticInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      differences: pulumi.decodeInput(
        map['differences'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1TestRunDifferenceResponse.fromMap,
        ),
      ),
      sessionParameters: pulumi.decodeInput(
        map['sessionParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        GoogleRpcStatusResponseDialogflowV3beta1.fromMap,
      ),
      textResponses: pulumi.decodeInput(
        map['textResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ResponseMessageTextResponse.fromMap,
        ),
      ),
      triggeredIntent: pulumi.decodeObjectInput(
        map['triggeredIntent'],
        GoogleCloudDialogflowCxV3beta1IntentResponse.fromMap,
      ),
    );
  }
}
