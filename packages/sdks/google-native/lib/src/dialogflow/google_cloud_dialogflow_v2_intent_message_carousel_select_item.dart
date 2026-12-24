// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_image.dart';
import 'google_cloud_dialogflow_v2_intent_message_select_item_info.dart';

/// An item in the carousel.
class const GoogleCloudDialogflowV2IntentMessageCarouselSelectItem({
  /// Optional. The body text of the card.
  final pulumi.Input<String?>? description,

  /// Optional. The image to display.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageImage?>? image,

  /// Additional info about the option item.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageSelectItemInfo
  >
  info,

  /// Title of the carousel item.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'info':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageSelectItemInfo,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2IntentMessageImage.fromMap,
      ),
      info: pulumi.decodeObjectInput(
        map['info'],
        GoogleCloudDialogflowV2IntentMessageSelectItemInfo.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
