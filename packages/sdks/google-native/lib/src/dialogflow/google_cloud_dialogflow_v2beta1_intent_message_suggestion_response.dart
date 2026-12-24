// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The suggestion chip message that the user can tap to quickly post a reply to the conversation.
class const GoogleCloudDialogflowV2beta1IntentMessageSuggestionResponse({
  /// The text shown the in the suggestion chip.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'title': title};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(title: pulumi.decodeInput(map['title'], pulumi.decodeString));
  }
}
