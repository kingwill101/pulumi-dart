// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_list_select_item_response.dart';

/// The card for presenting a list of options to select from.
class const GoogleCloudDialogflowV2beta1IntentMessageListSelectResponse({
  /// List items.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageListSelectItemResponse>
  >
  items,

  /// Optional. Subtitle of the list.
  required final pulumi.Input<String> subtitle,

  /// Optional. The overall title of the list.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageListSelectItemResponse
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageListSelectItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subtitle': subtitle,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageListSelectItemResponse
              .fromMap,
        ),
      ),
      subtitle: pulumi.decodeInput(map['subtitle'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
