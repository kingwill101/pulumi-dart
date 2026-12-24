// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The text response message.
class const GoogleCloudDialogflowV2beta1IntentMessageTextResponse({
  /// Optional. The collection of the agent's responses.
  required final pulumi.Input<List<String>> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeInput(
        map['text'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
