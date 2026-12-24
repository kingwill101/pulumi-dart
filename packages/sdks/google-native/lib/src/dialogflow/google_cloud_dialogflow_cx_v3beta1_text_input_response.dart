// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the natural language text to be processed.
class const GoogleCloudDialogflowCxV3beta1TextInputResponse({
  /// The UTF-8 encoded natural language text to be processed. Text length must not exceed 256 characters.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(text: pulumi.decodeInput(map['text'], pulumi.decodeString));
  }
}
