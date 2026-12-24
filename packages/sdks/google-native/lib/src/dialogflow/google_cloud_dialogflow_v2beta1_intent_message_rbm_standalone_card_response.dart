// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_card_content_response.dart';

/// Standalone Rich Business Messaging (RBM) rich card. Rich cards allow you to respond to users with more vivid content, e.g. with media and suggestions. You can group multiple rich cards into one using RbmCarouselCard but carousel cards will give you less control over the card layout.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardResponse({
  /// Card content.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentResponse
  >
  cardContent,

  /// Orientation of the card.
  required final pulumi.Input<String> cardOrientation,

  /// Required if orientation is horizontal. Image preview alignment for standalone cards with horizontal layout.
  required final pulumi.Input<String> thumbnailImageAlignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardContent':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentResponse,
            Map<String, dynamic>
          >(cardContent, (value) => value.toMap()),
      'cardOrientation': cardOrientation,
      'thumbnailImageAlignment': thumbnailImageAlignment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardContent: pulumi.decodeObjectInput(
        map['cardContent'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentResponse.fromMap,
      ),
      cardOrientation: pulumi.decodeInput(
        map['cardOrientation'],
        pulumi.decodeString,
      ),
      thumbnailImageAlignment: pulumi.decodeInput(
        map['thumbnailImageAlignment'],
        pulumi.decodeString,
      ),
    );
  }
}
