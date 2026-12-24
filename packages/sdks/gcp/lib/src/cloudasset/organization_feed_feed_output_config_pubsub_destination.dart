// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationFeedFeedOutputConfigPubsubDestination({
  /// Destination on Cloud Pubsub topic.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(topic: pulumi.decodeInput(map['topic'], pulumi.decodeString));
  }
}
