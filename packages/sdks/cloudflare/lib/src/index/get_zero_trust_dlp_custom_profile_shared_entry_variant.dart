// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpCustomProfileSharedEntryVariant({
  /// For `type: PromptTopic`: A customer-facing explanation of what this predefined AI prompt topic represents.
  required final pulumi.Input<String> description,

  /// Available values: "Intent", "Content".
  required final pulumi.Input<String> topicType,

  /// Available values: "PromptTopic", "General".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'topicType': topicType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      topicType: pulumi.decodeInput(map['topicType'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
