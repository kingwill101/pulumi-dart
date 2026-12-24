// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rich Business Messaging (RBM) suggested reply that the user can click instead of typing in their own response.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedReplyResponse({
  /// Opaque payload that the Dialogflow receives in a user event when the user taps the suggested reply. This data will be also forwarded to webhook to allow performing custom business logic.
  required final pulumi.Input<String> postbackData,

  /// Suggested reply text.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'postbackData': postbackData, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postbackData: pulumi.decodeInput(
        map['postbackData'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
