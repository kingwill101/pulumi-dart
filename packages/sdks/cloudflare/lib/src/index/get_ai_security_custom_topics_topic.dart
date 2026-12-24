// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSecurityCustomTopicsTopic({
  /// Unique label identifier. Must contain only lowercase letters (a–z), digits (0–9), and hyphens.
  required final pulumi.Input<String> label,

  /// Description of the topic category. Must contain 2–50 UTF-8 bytes. Text in any language is supported, including spaces, numbers, punctuation, and symbols. Tabs, line breaks, invalid text, and invisible formatting characters are not allowed.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label, 'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
