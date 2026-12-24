// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_browse_carousel_card_browse_carousel_card_item_open_url_action.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image.dart';

/// Browsing carousel tile
class const GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItem({
  /// Optional. Description of the carousel item. Maximum of four lines of text.
  final pulumi.Input<String?>? description,

  /// Optional. Text that appears at the bottom of the Browse Carousel Card. Maximum of one line of text.
  final pulumi.Input<String?>? footer,

  /// Optional. Hero image for the carousel item.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>? image,

  /// Action to present to the user.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlAction
  >
  openUriAction,

  /// Title of the carousel item. Maximum of two lines of text.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'footer': ?footer,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'openUriAction':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlAction,
            Map<String, dynamic>
          >(openUriAction, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      footer: pulumi.decodeOptionalInput(map['footer'], pulumi.decodeString),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      openUriAction: pulumi.decodeObjectInput(
        map['openUriAction'],
        GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlAction
            .fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
