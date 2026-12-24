// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_card_content.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_carousel_card_card_width.dart';

/// Carousel Rich Business Messaging (RBM) rich card. Rich cards allow you to respond to users with more vivid content, e.g. with media and suggestions. If you want to show a single card with more control over the layout, please use RbmStandaloneCard instead.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCard({
  /// The cards in the carousel. A carousel must have at least 2 cards and at most 10.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageRbmCardContent>
  >
  cardContents,

  /// The width of the cards in the carousel.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth
  >
  cardWidth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardContents':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2beta1IntentMessageRbmCardContent>,
            List<Map<String, dynamic>>
          >(
            cardContents,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageRbmCardContent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cardWidth':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth,
            String
          >(cardWidth, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardContents: pulumi.decodeInput(
        map['cardContents'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageRbmCardContent.fromMap,
        ),
      ),
      cardWidth: pulumi.decodeEnumInput(
        map['cardWidth'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth
            .fromValue,
      ),
    );
  }
}
