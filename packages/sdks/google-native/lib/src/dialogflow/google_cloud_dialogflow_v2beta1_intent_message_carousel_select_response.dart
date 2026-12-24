// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_carousel_select_item_response.dart';

/// The card for presenting a carousel of options to select from.
class const GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectResponse({
  /// Carousel items.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectItemResponse>
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectItemResponse
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectItemResponse
              .fromMap,
        ),
      ),
    );
  }
}
