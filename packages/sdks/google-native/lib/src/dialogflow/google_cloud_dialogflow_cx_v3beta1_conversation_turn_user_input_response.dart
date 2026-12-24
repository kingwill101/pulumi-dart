// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_query_input_response.dart';

/// The input from the human user.
class const GoogleCloudDialogflowCxV3beta1ConversationTurnUserInputResponse({
  /// Whether sentiment analysis is enabled.
  required final pulumi.Input<bool> enableSentimentAnalysis,

  /// Parameters that need to be injected into the conversation during intent detection.
  required final pulumi.Input<Map<String, String>> injectedParameters,

  /// Supports text input, event input, dtmf input in the test case.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1QueryInputResponse>
  input,

  /// If webhooks should be allowed to trigger in response to the user utterance. Often if parameters are injected, webhooks should not be enabled.
  required final pulumi.Input<bool> isWebhookEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableSentimentAnalysis': enableSentimentAnalysis,
      'injectedParameters': injectedParameters,
      'input':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1QueryInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isWebhookEnabled': isWebhookEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSentimentAnalysis: pulumi.decodeInput(
        map['enableSentimentAnalysis'],
        pulumi.decodeBool,
      ),
      injectedParameters: pulumi.decodeInput(
        map['injectedParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      input: pulumi.decodeObjectInput(
        map['input'],
        GoogleCloudDialogflowCxV3beta1QueryInputResponse.fromMap,
      ),
      isWebhookEnabled: pulumi.decodeInput(
        map['isWebhookEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
