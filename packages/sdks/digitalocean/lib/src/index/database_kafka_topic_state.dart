// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_kafka_topic_config.dart';

/// Input properties used for looking up and filtering DatabaseKafkaTopic resources.
class const DatabaseKafkaTopicState({
  /// The ID of the source database cluster. Note: This must be a Kafka cluster.
  final pulumi.Input<String?>? clusterId,

  /// A set of advanced configuration parameters. Defaults will be set for any of the parameters that are not included.
  /// The `config` block is documented below.
  final pulumi.Input<List<DatabaseKafkaTopicConfig>?>? configs,

  /// The name for the topic.
  final pulumi.Input<String?>? name,

  /// The number of partitions for the topic. Default and minimum set at 3, maximum is 2048.
  final pulumi.Input<int?>? partitionCount,

  /// The number of nodes that topics are replicated across. Default and minimum set at 2, maximum is the number of nodes in the cluster.
  final pulumi.Input<int?>? replicationFactor,

  /// The current status of the topic. Possible values are 'active', 'configuring', and 'deleting'.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseKafkaTopicConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseKafkaTopicConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'partitionCount': ?partitionCount,
      'replicationFactor': ?replicationFactor,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseKafkaTopicConfig.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      replicationFactor: pulumi.decodeOptionalInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
