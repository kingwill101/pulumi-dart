// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_timeouts.dart';

/// {@template pulumi_msk_topic_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_msk_topic_topic_args_doc}
class const TopicArgs({
  /// ARN that uniquely identifies MSK Cluster.
  required final pulumi.Input<String> clusterArn,

  /// Explicit configured Kafka configuration in JSON format for Topic.
  final pulumi.Input<String?>? configs,

  /// Name of Topic.
  final pulumi.Input<String?>? name,

  /// Number of partitions for Topic.
  required final pulumi.Input<int> partitionCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Replication factor for Topic.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> replicationFactor,
  final pulumi.Input<TopicTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'configs': ?configs,
      'name': ?name,
      'partitionCount': partitionCount,
      'region': ?region,
      'replicationFactor': replicationFactor,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TopicTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      configs: pulumi.decodeOptionalInput(map['configs'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TopicTimeouts.fromMap,
      ),
    );
  }
}
