// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_list_select_item.dart';

/// The card for presenting a list of options to select from.
class const GoogleCloudDialogflowV2IntentMessageListSelect({
  /// List items.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageListSelectItem>
  >
  items,

  /// Optional. Subtitle of the list.
  final pulumi.Input<String?>? subtitle,

  /// Optional. The overall title of the list.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2IntentMessageListSelectItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageListSelectItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subtitle': ?subtitle,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageListSelectItem.fromMap,
        ),
      ),
      subtitle: pulumi.decodeOptionalInput(
        map['subtitle'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
