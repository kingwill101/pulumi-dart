// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_kafka_cluster.dart';
import 'replicator_log_delivery.dart';
import 'replicator_replication_info_list.dart';

/// {@template pulumi_msk_replicator_replicator_args_doc}
/// The set of arguments for Replicator.
/// {@endtemplate}
/// {@macro pulumi_msk_replicator_replicator_args_doc}
class const ReplicatorArgs({
  /// Summary description of the replicator.
  final pulumi.Input<String?>? description,

  /// Source and target Kafka clusters for the replicator. Exactly two blocks are required. See `kafkaCluster` Block below.
  required final pulumi.Input<List<ReplicatorKafkaCluster>> kafkaClusters,

  /// Configuration block for delivering replicator logs to customer destinations. See `logDelivery` Block below.
  final pulumi.Input<ReplicatorLogDelivery?>? logDelivery,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of replication configurations, where each configuration targets a given source cluster to target cluster replication flow. See `replicationInfoList` Block below.
  required final pulumi.Input<ReplicatorReplicationInfoList>
  replicationInfoList,

  /// Name of the replicator.
  required final pulumi.Input<String> replicatorName,

  /// ARN of the IAM role used by the replicator to access resources in the customer's account (e.g source and target clusters).
  required final pulumi.Input<String> serviceExecutionRoleArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'kafkaClusters':
          pulumi.Input.mapInputValue<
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
          pulumi.Input.mapInputValue<
            ReplicatorReplicationInfoList,
            Map<String, dynamic>
          >(replicationInfoList, (value) => value.toMap()),
      'replicatorName': replicatorName,
      'serviceExecutionRoleArn': serviceExecutionRoleArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaClusters: pulumi.decodeInput(
        map['kafkaClusters'],
        (value) =>
            pulumi.decodeObjectList(value, ReplicatorKafkaCluster.fromMap),
      ),
      logDelivery: pulumi.decodeOptionalObjectInput(
        map['logDelivery'],
        ReplicatorLogDelivery.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationInfoList: pulumi.decodeObjectInput(
        map['replicationInfoList'],
        ReplicatorReplicationInfoList.fromMap,
      ),
      replicatorName: pulumi.decodeInput(
        map['replicatorName'],
        pulumi.decodeString,
      ),
      serviceExecutionRoleArn: pulumi.decodeInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
