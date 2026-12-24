// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_card_button_response.dart';

/// The card response message.
class const GoogleCloudDialogflowV2beta1IntentMessageCardResponse({
  /// Optional. The collection of card buttons.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageCardButtonResponse>
  >
  buttons,

  /// Optional. The public URI to an image file for the card.
  required final pulumi.Input<String> imageUri,

  /// Optional. The subtitle of the card.
  required final pulumi.Input<String> subtitle,

  /// Optional. The title of the card.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2beta1IntentMessageCardButtonResponse>,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageCardButtonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageUri': imageUri,
      'subtitle': subtitle,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttons: pulumi.decodeInput(
        map['buttons'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageCardButtonResponse.fromMap,
        ),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      subtitle: pulumi.decodeInput(map['subtitle'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
