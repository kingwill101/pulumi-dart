// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpEntryVariant({
  /// For `type: PromptTopic`: A customer-facing explanation of what this predefined AI prompt topic represents.
  final pulumi.Input<String?>? description,

  /// Available values: "Intent", "Content".
  final pulumi.Input<String?>? topicType,

  /// Available values: "custom", "predefined", "integration".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'topicType': ?topicType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      topicType: pulumi.decodeOptionalInput(
        map['topicType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
