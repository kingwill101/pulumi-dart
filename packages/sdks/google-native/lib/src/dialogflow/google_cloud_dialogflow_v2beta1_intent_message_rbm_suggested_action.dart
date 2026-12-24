// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_suggested_action_rbm_suggested_action_dial.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_suggested_action_rbm_suggested_action_open_uri.dart';

/// Rich Business Messaging (RBM) suggested client-side action that the user can choose from the card.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedAction({
  /// Suggested client side action: Dial a phone number
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDial?
  >?
  dial,

  /// Suggested client side action: Open a URI on device
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUri?
  >?
  openUrl,

  /// Opaque payload that the Dialogflow receives in a user event when the user taps the suggested action. This data will be also forwarded to webhook to allow performing custom business logic.
  final pulumi.Input<String?>? postbackData,

  /// Suggested client side action: Share user location
  final pulumi.Input<Map<String, dynamic>?>? shareLocation,

  /// Text to display alongside the action.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dial':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDial,
            Map<String, dynamic>
          >(dial, (value) => value.toMap()),
      'openUrl':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUri,
            Map<String, dynamic>
          >(openUrl, (value) => value.toMap()),
      'postbackData': ?postbackData,
      'shareLocation': ?shareLocation,
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dial: pulumi.decodeOptionalObjectInput(
        map['dial'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDial
            .fromMap,
      ),
      openUrl: pulumi.decodeOptionalObjectInput(
        map['openUrl'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionOpenUri
            .fromMap,
      ),
      postbackData: pulumi.decodeOptionalInput(
        map['postbackData'],
        pulumi.decodeString,
      ),
      shareLocation: pulumi.decodeOptionalInput(
        map['shareLocation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
