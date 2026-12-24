// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_basic_card_button_open_uri_action.dart';

/// The button object that appears at the bottom of a card.
class const GoogleCloudDialogflowV2IntentMessageBasicCardButton({
  /// Action to take when a user taps on the button.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageBasicCardButtonOpenUriAction
  >
  openUriAction,

  /// The title of the button.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openUriAction':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageBasicCardButtonOpenUriAction,
            Map<String, dynamic>
          >(openUriAction, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openUriAction: pulumi.decodeObjectInput(
        map['openUriAction'],
        GoogleCloudDialogflowV2IntentMessageBasicCardButtonOpenUriAction
            .fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
