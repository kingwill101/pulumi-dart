// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card_button.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image.dart';

/// The basic card message. Useful for displaying information.
class const GoogleCloudDialogflowV2beta1IntentMessageBasicCard({
  /// Optional. The collection of card buttons.
  final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageBasicCardButton>?
  >?
  buttons,

  /// Required, unless image is present. The body text of the card.
  final pulumi.Input<String?>? formattedText,

  /// Optional. The image for the card.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>? image,

  /// Optional. The subtitle of the card.
  final pulumi.Input<String?>? subtitle,

  /// Optional. The title of the card.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2beta1IntentMessageBasicCardButton>,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageBasicCardButton,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'formattedText': ?formattedText,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'subtitle': ?subtitle,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttons: pulumi.decodeOptionalInput(
        map['buttons'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageBasicCardButton.fromMap,
        ),
      ),
      formattedText: pulumi.decodeOptionalInput(
        map['formattedText'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      subtitle: pulumi.decodeOptionalInput(
        map['subtitle'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
