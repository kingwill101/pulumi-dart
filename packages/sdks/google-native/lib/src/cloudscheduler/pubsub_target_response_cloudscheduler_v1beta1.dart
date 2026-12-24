// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pub/Sub target. The job will be delivered by publishing a message to the given Pub/Sub topic.
class const PubsubTargetResponseCloudschedulerV1beta1({
  /// Attributes for PubsubMessage. Pubsub message must contain either non-empty data, or at least one attribute.
  required final pulumi.Input<Map<String, String>> attributes,

  /// The message payload for PubsubMessage. Pubsub message must contain either non-empty data, or at least one attribute.
  required final pulumi.Input<String> data,

  /// The name of the Cloud Pub/Sub topic to which messages will be published when a job is delivered. The topic name must be in the same format as required by Pub/Sub's [PublishRequest.name](https://cloud.google.com/pubsub/docs/reference/rpc/google.pubsub.v1#publishrequest), for example `projects/PROJECT_ID/topics/TOPIC_ID`. The topic must be in the same project as the Cloud Scheduler job.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'data': data,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
