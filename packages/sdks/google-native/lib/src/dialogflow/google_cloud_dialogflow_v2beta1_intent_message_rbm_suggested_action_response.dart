// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_suggested_action_rbm_suggested_action_dial_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_suggested_action_rbm_suggested_action_open_uri_response.dart';

/// Rich Business Messaging (RBM) suggested client-side action that the user can choose from the card.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionResponse({
  /// Suggested client side action: Dial a phone number
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDialResponse
  >
  dial,

  /// Suggested client side action: Open a URI on device
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUriResponse
  >
  openUrl,

  /// Opaque payload that the Dialogflow receives in a user event when the user taps the suggested action. This data will be also forwarded to webhook to allow performing custom business logic.
  required final pulumi.Input<String> postbackData,

  /// Suggested client side action: Share user location
  required final pulumi.Input<Map<String, dynamic>> shareLocation,

  /// Text to display alongside the action.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dial':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDialResponse,
            Map<String, dynamic>
          >(dial, (value) => value.toMap()),
      'openUrl':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUriResponse,
            Map<String, dynamic>
          >(openUrl, (value) => value.toMap()),
      'postbackData': postbackData,
      'shareLocation': shareLocation,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dial: pulumi.decodeObjectInput(
        map['dial'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDialResponse
            .fromMap,
      ),
      openUrl: pulumi.decodeObjectInput(
        map['openUrl'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUriResponse
            .fromMap,
      ),
      postbackData: pulumi.decodeInput(
        map['postbackData'],
        pulumi.decodeString,
      ),
      shareLocation: pulumi.decodeInput(
        map['shareLocation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
