// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card_button_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image_response.dart';

/// The basic card message. Useful for displaying information.
class const GoogleCloudDialogflowV2beta1IntentMessageBasicCardResponse({
  /// Optional. The collection of card buttons.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse>
  >
  buttons,

  /// Required, unless image is present. The body text of the card.
  required final pulumi.Input<String> formattedText,

  /// Optional. The image for the card.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  image,

  /// Optional. The subtitle of the card.
  required final pulumi.Input<String> subtitle,

  /// Optional. The title of the card.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse
            >,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'formattedText': formattedText,
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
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
          GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse
              .fromMap,
        ),
      ),
      formattedText: pulumi.decodeInput(
        map['formattedText'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      subtitle: pulumi.decodeInput(map['subtitle'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
