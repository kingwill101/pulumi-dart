// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Pub/Sub connector used by the job.
class const PubSubIODetailsResponse({
  /// Subscription used in the connection.
  required final pulumi.Input<String> subscription,

  /// Topic accessed in the connection.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subscription': subscription, 'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscription: pulumi.decodeInput(
        map['subscription'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
