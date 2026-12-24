// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_kafka_cluster.dart';
import 'replicator_log_delivery.dart';
import 'replicator_replication_info_list.dart';

/// Input properties used for looking up and filtering Replicator resources.
class const ReplicatorState({
  /// ARN of the Replicator.
  final pulumi.Input<String?>? arn,

  /// Current version of the MSK Replicator.
  final pulumi.Input<String?>? currentVersion,

  /// Summary description of the replicator.
  final pulumi.Input<String?>? description,

  /// Source and target Kafka clusters for the replicator. Exactly two blocks are required. See `kafkaCluster` Block below.
  final pulumi.Input<List<ReplicatorKafkaCluster>?>? kafkaClusters,

  /// Configuration block for delivering replicator logs to customer destinations. See `logDelivery` Block below.
  final pulumi.Input<ReplicatorLogDelivery?>? logDelivery,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of replication configurations, where each configuration targets a given source cluster to target cluster replication flow. See `replicationInfoList` Block below.
  final pulumi.Input<ReplicatorReplicationInfoList?>? replicationInfoList,

  /// Name of the replicator.
  final pulumi.Input<String?>? replicatorName,

  /// ARN of the IAM role used by the replicator to access resources in the customer's account (e.g source and target clusters).
  final pulumi.Input<String?>? serviceExecutionRoleArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'currentVersion': ?currentVersion,
      'description': ?description,
      'kafkaClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicatorKafkaCluster>,
            List<Map<String, dynamic>>
          >(
            kafkaClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatorKafkaCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logDelivery':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorLogDelivery,
            Map<String, dynamic>
          >(logDelivery, (value) => value.toMap()),
      'region': ?region,
      'replicationInfoList':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorReplicationInfoList,
            Map<String, dynamic>
          >(replicationInfoList, (value) => value.toMap()),
      'replicatorName': ?replicatorName,
      'serviceExecutionRoleArn': ?serviceExecutionRoleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaClusters: pulumi.decodeOptionalInput(
        map['kafkaClusters'],
        (value) =>
            pulumi.decodeObjectList(value, ReplicatorKafkaCluster.fromMap),
      ),
      logDelivery: pulumi.decodeOptionalObjectInput(
        map['logDelivery'],
        ReplicatorLogDelivery.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationInfoList: pulumi.decodeOptionalObjectInput(
        map['replicationInfoList'],
        ReplicatorReplicationInfoList.fromMap,
      ),
      replicatorName: pulumi.decodeOptionalInput(
        map['replicatorName'],
        pulumi.decodeString,
      ),
      serviceExecutionRoleArn: pulumi.decodeOptionalInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
