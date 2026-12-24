// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Contains information about a button.
class const GoogleCloudDialogflowV2beta1IntentMessageCardButtonResponse({
  /// Optional. The text to send back to the Dialogflow API or a URI to open.
  required final pulumi.Input<String> postback,

  /// Optional. The text to show on the button.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'postback': postback, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postback: pulumi.decodeInput(map['postback'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
