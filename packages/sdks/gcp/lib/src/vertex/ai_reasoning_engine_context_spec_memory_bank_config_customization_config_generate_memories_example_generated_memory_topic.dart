// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemoryTopic({
  /// Represents the custom memory topic label.
  final pulumi.Input<String?>? customMemoryTopicLabel,

  /// Represents the managed memory topic. Possible values: ["USER_PERSONAL_INFO", "USER_PREFERENCES", "KEY_CONVERSATION_DETAILS", "EXPLICIT_INSTRUCTIONS"]
  final pulumi.Input<String?>? managedMemoryTopic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMemoryTopicLabel': ?customMemoryTopicLabel,
      'managedMemoryTopic': ?managedMemoryTopic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMemoryTopicLabel: pulumi.decodeOptionalInput(
        map['customMemoryTopicLabel'],
        pulumi.decodeString,
      ),
      managedMemoryTopic: pulumi.decodeOptionalInput(
        map['managedMemoryTopic'],
        pulumi.decodeString,
      ),
    );
  }
}
