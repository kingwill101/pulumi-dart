// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_image.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_select_item_info.dart';

/// An item in the list.
class const GoogleCloudDialogflowV2beta1IntentMessageListSelectItem({
  /// Optional. The main text describing the item.
  final pulumi.Input<String?>? description,

  /// Optional. The image to display.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>? image,

  /// Additional information about this option.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageSelectItemInfo
  >
  info,

  /// The title of the list item.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'info':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageSelectItemInfo,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      info: pulumi.decodeObjectInput(
        map['info'],
        GoogleCloudDialogflowV2beta1IntentMessageSelectItemInfo.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
