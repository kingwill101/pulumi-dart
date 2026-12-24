// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_query_input.dart';

/// The input from the human user.
class const GoogleCloudDialogflowCxV3beta1ConversationTurnUserInput({
  /// Whether sentiment analysis is enabled.
  final pulumi.Input<bool?>? enableSentimentAnalysis,

  /// Parameters that need to be injected into the conversation during intent detection.
  final pulumi.Input<Map<String, String>?>? injectedParameters,

  /// Supports text input, event input, dtmf input in the test case.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1QueryInput?>? input,

  /// If webhooks should be allowed to trigger in response to the user utterance. Often if parameters are injected, webhooks should not be enabled.
  final pulumi.Input<bool?>? isWebhookEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableSentimentAnalysis': ?enableSentimentAnalysis,
      'injectedParameters': ?injectedParameters,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1QueryInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isWebhookEnabled': ?isWebhookEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSentimentAnalysis: pulumi.decodeOptionalInput(
        map['enableSentimentAnalysis'],
        pulumi.decodeBool,
      ),
      injectedParameters: pulumi.decodeOptionalInput(
        map['injectedParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        GoogleCloudDialogflowCxV3beta1QueryInput.fromMap,
      ),
      isWebhookEnabled: pulumi.decodeOptionalInput(
        map['isWebhookEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
