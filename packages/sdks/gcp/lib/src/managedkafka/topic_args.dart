// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedkafka_topic_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_managedkafka_topic_topic_args_doc}
class const TopicArgs({
  /// The cluster name.
  required final pulumi.Input<String> cluster,

  /// Configuration for the topic that are overridden from the cluster defaults. The key of the map is a Kafka topic property name, for example: `cleanup.policy=compact`, `compression.type=producer`.
  final pulumi.Input<Map<String, String>?>? configs,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// ID of the location of the Kafka resource. See https://cloud.google.com/managed-kafka/docs/locations for a list of supported locations.
  required final pulumi.Input<String> location,

  /// The number of partitions in a topic. You can increase the partition count for a topic, but you cannot decrease it. Increasing partitions for a topic that uses a key might change how messages are distributed.
  final pulumi.Input<int?>? partitionCount,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The number of replicas of each partition. A replication factor of 3 is recommended for high availability.
  required final pulumi.Input<int> replicationFactor,

  /// The ID to use for the topic, which will become the final component of the topic's name. This value is structured like: `my-topic-name`.
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'configs': ?configs,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'partitionCount': ?partitionCount,
      'project': ?project,
      'replicationFactor': replicationFactor,
      'topicId': topicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      replicationFactor: pulumi.decodeInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
