// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobPubsubTarget({
  /// Attributes for PubsubMessage.
  /// Pubsub message must contain either non-empty data, or at least one attribute.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// The message payload for PubsubMessage.
  /// Pubsub message must contain either non-empty data, or at least one attribute.
  /// A base64-encoded string.
  final pulumi.Input<String?>? data,

  /// The full resource name for the Cloud Pub/Sub topic to which
  /// messages will be published when a job is delivered. ~&gt;**NOTE:**
  /// The topic name must be in the same format as required by PubSub's
  /// PublishRequest.name, e.g. `projects/my-project/topics/my-topic`.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'data': ?data,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
