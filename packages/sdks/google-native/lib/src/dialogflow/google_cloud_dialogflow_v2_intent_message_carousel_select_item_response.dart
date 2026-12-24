// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_image_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_select_item_info_response.dart';

/// An item in the carousel.
class const GoogleCloudDialogflowV2IntentMessageCarouselSelectItemResponse({
  /// Optional. The body text of the card.
  required final pulumi.Input<String> description,

  /// Optional. The image to display.
  required final pulumi.Input<GoogleCloudDialogflowV2IntentMessageImageResponse>
  image,

  /// Additional info about the option item.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageSelectItemInfoResponse
  >
  info,

  /// Title of the carousel item.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'info':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageSelectItemInfoResponse,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2IntentMessageImageResponse.fromMap,
      ),
      info: pulumi.decodeObjectInput(
        map['info'],
        GoogleCloudDialogflowV2IntentMessageSelectItemInfoResponse.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
