// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Pub/Sub destination.
class const PubsubDestinationResponse({
  /// The name of the Pub/Sub topic to publish job completion notification to. For example: `projects/{project}/topics/{topic}`.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(topic: pulumi.decodeInput(map['topic'], pulumi.decodeString));
  }
}
