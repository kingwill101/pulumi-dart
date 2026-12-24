// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicCustomMemoryTopic({
  /// Description of custom memory topic.
  final pulumi.Input<String?>? description,

  /// Label of custom memory topic.
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'label': ?label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}
