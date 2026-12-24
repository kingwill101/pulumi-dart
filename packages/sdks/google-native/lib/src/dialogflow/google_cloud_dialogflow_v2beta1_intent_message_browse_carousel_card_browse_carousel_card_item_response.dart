// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_browse_carousel_card_browse_carousel_card_item_open_url_action_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image_response.dart';

/// Browsing carousel tile
class const GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemResponse({
  /// Optional. Description of the carousel item. Maximum of four lines of text.
  required final pulumi.Input<String> description,

  /// Optional. Text that appears at the bottom of the Browse Carousel Card. Maximum of one line of text.
  required final pulumi.Input<String> footer,

  /// Optional. Hero image for the carousel item.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  image,

  /// Action to present to the user.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionResponse
  >
  openUriAction,

  /// Title of the carousel item. Maximum of two lines of text.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'footer': footer,
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'openUriAction':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionResponse,
            Map<String, dynamic>
          >(openUriAction, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      footer: pulumi.decodeInput(map['footer'], pulumi.decodeString),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      openUriAction: pulumi.decodeObjectInput(
        map['openUriAction'],
        GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionResponse
            .fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
