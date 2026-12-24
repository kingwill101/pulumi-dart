// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the action responsible for publishing messages to a Pub/Sub topic.
class const GoogleCloudContentwarehouseV1PublishActionResponse({
  /// Messages to be published.
  required final pulumi.Input<List<String>> messages,

  /// The topic id in the Pub/Sub service for which messages will be published to.
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messages': messages, 'topicId': topicId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
