// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_carousel_select_item.dart';

/// The card for presenting a carousel of options to select from.
class const GoogleCloudDialogflowV2IntentMessageCarouselSelect({
  /// Carousel items.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageCarouselSelectItem>
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2IntentMessageCarouselSelectItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageCarouselSelectItem,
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
          GoogleCloudDialogflowV2IntentMessageCarouselSelectItem.fromMap,
        ),
      ),
    );
  }
}
