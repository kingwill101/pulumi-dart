// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_browse_carousel_card_browse_carousel_card_item_response.dart';

/// Browse Carousel Card for Actions on Google. https://developers.google.com/actions/assistant/responses#browsing_carousel
class const GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardResponse({
  /// Optional. Settings for displaying the image. Applies to every image in items.
  required final pulumi.Input<String> imageDisplayOptions,

  /// List of items in the Browse Carousel Card. Minimum of two items, maximum of ten.
  required final pulumi.Input<
    List<
      GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemResponse
    >
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageDisplayOptions': imageDisplayOptions,
      'items':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemResponse
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageDisplayOptions: pulumi.decodeInput(
        map['imageDisplayOptions'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemResponse
              .fromMap,
        ),
      ),
    );
  }
}
