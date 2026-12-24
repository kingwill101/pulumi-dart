// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_intent.dart';
import 'google_cloud_dialogflow_cx_v3_page.dart';
import 'google_cloud_dialogflow_cx_v3_response_message_text.dart';
import 'google_rpc_status.dart';

/// The output from the virtual agent.
class const GoogleCloudDialogflowCxV3ConversationTurnVirtualAgentOutput({
  /// The Page on which the utterance was spoken. Only name and displayName will be set.
  final pulumi.Input<GoogleCloudDialogflowCxV3Page?>? currentPage,

  /// Input only. The diagnostic info output for the turn. Required to calculate the testing coverage.
  required final pulumi.Input<Map<String, String>> diagnosticInfo,

  /// The session parameters available to the bot at this point.
  final pulumi.Input<Map<String, String>?>? sessionParameters,

  /// Response error from the agent in the test result. If set, other output is empty.
  final pulumi.Input<GoogleRpcStatus?>? status,

  /// The text responses from the agent for the turn.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3ResponseMessageText>?>?
  textResponses,

  /// The Intent that triggered the response. Only name and displayName will be set.
  final pulumi.Input<GoogleCloudDialogflowCxV3Intent?>? triggeredIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentPage':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3Page,
            Map<String, dynamic>
          >(currentPage, (value) => value.toMap()),
      'diagnosticInfo': diagnosticInfo,
      'sessionParameters': ?sessionParameters,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleRpcStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'textResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3ResponseMessageText>,
            List<Map<String, dynamic>>
          >(
            textResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3ResponseMessageText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggeredIntent':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3Intent,
            Map<String, dynamic>
          >(triggeredIntent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentPage: pulumi.decodeOptionalObjectInput(
        map['currentPage'],
        GoogleCloudDialogflowCxV3Page.fromMap,
      ),
      diagnosticInfo: pulumi.decodeInput(
        map['diagnosticInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sessionParameters: pulumi.decodeOptionalInput(
        map['sessionParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        GoogleRpcStatus.fromMap,
      ),
      textResponses: pulumi.decodeOptionalInput(
        map['textResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3ResponseMessageText.fromMap,
        ),
      ),
      triggeredIntent: pulumi.decodeOptionalObjectInput(
        map['triggeredIntent'],
        GoogleCloudDialogflowCxV3Intent.fromMap,
      ),
    );
  }
}
