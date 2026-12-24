// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_replication_info_list_consumer_group_replication.dart';
import 'replicator_replication_info_list_topic_replication.dart';

class const ReplicatorReplicationInfoList({
  /// Configuration relating to consumer group replication. See `consumerGroupReplication` Block below.
  required final pulumi.Input<
    List<ReplicatorReplicationInfoListConsumerGroupReplication>
  >
  consumerGroupReplications,

  /// Alias of the source Kafka cluster.
  final pulumi.Input<String?>? sourceKafkaClusterAlias,

  /// ARN of the source Kafka cluster. Use for an Amazon MSK source. Exactly one of `sourceKafkaClusterArn` or `sourceKafkaClusterId` must be specified.
  final pulumi.Input<String?>? sourceKafkaClusterArn,

  /// Identifier of the source Kafka cluster. Use for a self-managed / on-premises Apache Kafka source (matches `apacheKafkaClusterId`). Exactly one of `sourceKafkaClusterArn` or `sourceKafkaClusterId` must be specified.
  final pulumi.Input<String?>? sourceKafkaClusterId,

  /// Type of compression to use writing records to target Kafka cluster.
  required final pulumi.Input<String> targetCompressionType,

  /// Alias of the target Kafka cluster.
  final pulumi.Input<String?>? targetKafkaClusterAlias,

  /// ARN of the target Kafka cluster. Use for an Amazon MSK target. Exactly one of `targetKafkaClusterArn` or `targetKafkaClusterId` must be specified.
  final pulumi.Input<String?>? targetKafkaClusterArn,

  /// Identifier of the target Kafka cluster. Use for a self-managed / on-premises Apache Kafka target (matches `apacheKafkaClusterId`). Exactly one of `targetKafkaClusterArn` or `targetKafkaClusterId` must be specified.
  final pulumi.Input<String?>? targetKafkaClusterId,

  /// Configuration relating to topic replication. See `topicReplication` Block below.
  required final pulumi.Input<
    List<ReplicatorReplicationInfoListTopicReplication>
  >
  topicReplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupReplications':
          pulumi.Input.mapInputValue<
            List<ReplicatorReplicationInfoListConsumerGroupReplication>,
            List<Map<String, dynamic>>
          >(
            consumerGroupReplications,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatorReplicationInfoListConsumerGroupReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceKafkaClusterAlias': ?sourceKafkaClusterAlias,
      'sourceKafkaClusterArn': ?sourceKafkaClusterArn,
      'sourceKafkaClusterId': ?sourceKafkaClusterId,
      'targetCompressionType': targetCompressionType,
      'targetKafkaClusterAlias': ?targetKafkaClusterAlias,
      'targetKafkaClusterArn': ?targetKafkaClusterArn,
      'targetKafkaClusterId': ?targetKafkaClusterId,
      'topicReplications':
          pulumi.Input.mapInputValue<
            List<ReplicatorReplicationInfoListTopicReplication>,
            List<Map<String, dynamic>>
          >(
            topicReplications,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatorReplicationInfoListTopicReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupReplications: pulumi.decodeInput(
        map['consumerGroupReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicatorReplicationInfoListConsumerGroupReplication.fromMap,
        ),
      ),
      sourceKafkaClusterAlias: pulumi.decodeOptionalInput(
        map['sourceKafkaClusterAlias'],
        pulumi.decodeString,
      ),
      sourceKafkaClusterArn: pulumi.decodeOptionalInput(
        map['sourceKafkaClusterArn'],
        pulumi.decodeString,
      ),
      sourceKafkaClusterId: pulumi.decodeOptionalInput(
        map['sourceKafkaClusterId'],
        pulumi.decodeString,
      ),
      targetCompressionType: pulumi.decodeInput(
        map['targetCompressionType'],
        pulumi.decodeString,
      ),
      targetKafkaClusterAlias: pulumi.decodeOptionalInput(
        map['targetKafkaClusterAlias'],
        pulumi.decodeString,
      ),
      targetKafkaClusterArn: pulumi.decodeOptionalInput(
        map['targetKafkaClusterArn'],
        pulumi.decodeString,
      ),
      targetKafkaClusterId: pulumi.decodeOptionalInput(
        map['targetKafkaClusterId'],
        pulumi.decodeString,
      ),
      topicReplications: pulumi.decodeInput(
        map['topicReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicatorReplicationInfoListTopicReplication.fromMap,
        ),
      ),
    );
  }
}
