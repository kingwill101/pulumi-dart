// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_suggestion_response.dart';

/// Rich Business Messaging (RBM) text response with suggestions.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmTextResponse({
  /// Optional. One or more suggestions to show to the user.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestionResponse>
  >
  rbmSuggestion,

  /// Text sent and displayed to the user.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rbmSuggestion':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestionResponse
            >,
            List<Map<String, dynamic>>
          >(
            rbmSuggestion,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rbmSuggestion: pulumi.decodeInput(
        map['rbmSuggestion'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestionResponse
              .fromMap,
        ),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
