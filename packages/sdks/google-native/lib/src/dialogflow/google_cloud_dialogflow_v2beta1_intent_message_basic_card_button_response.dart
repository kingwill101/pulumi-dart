// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card_button_open_uri_action_response.dart';

/// The button object that appears at the bottom of a card.
class const GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse({
  /// Action to take when a user taps on the button.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonOpenUriActionResponse
  >
  openUriAction,

  /// The title of the button.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openUriAction':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonOpenUriActionResponse,
            Map<String, dynamic>
          >(openUriAction, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openUriAction: pulumi.decodeObjectInput(
        map['openUriAction'],
        GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonOpenUriActionResponse
            .fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
