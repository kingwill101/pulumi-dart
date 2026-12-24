// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Pub/Sub destination.
class const PubsubDestinationResponse({
  /// The name of the Pub/Sub topic to publish to. Example: `projects/PROJECT_ID/topics/TOPIC_ID`.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(topic: pulumi.decodeInput(map['topic'], pulumi.decodeString));
  }
}
