// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Pub/Sub destination.
class const PubsubDestination({
  /// The name of the Pub/Sub topic to publish to. Example: `projects/PROJECT_ID/topics/TOPIC_ID`.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topic': ?topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
