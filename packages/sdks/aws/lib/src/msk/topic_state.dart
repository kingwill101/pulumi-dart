// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_timeouts.dart';

/// Input properties used for looking up and filtering Topic resources.
class const TopicState({
  /// ARN of the Topic.
  final pulumi.Input<String?>? arn,

  /// ARN that uniquely identifies MSK Cluster.
  final pulumi.Input<String?>? clusterArn,

  /// Explicit configured Kafka configuration in JSON format for Topic.
  final pulumi.Input<String?>? configs,

  /// Aggregated Kafka configuration in JSON format for Topic, both explicit set values from `configs` and implicit set values (AWS default configuration, historically set values or manual configuration from outside Terraform).
  final pulumi.Input<String?>? configsActual,

  /// Name of Topic.
  final pulumi.Input<String?>? name,

  /// Number of partitions for Topic.
  final pulumi.Input<int?>? partitionCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Replication factor for Topic.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? replicationFactor,
  final pulumi.Input<TopicTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterArn': ?clusterArn,
      'configs': ?configs,
      'configsActual': ?configsActual,
      'name': ?name,
      'partitionCount': ?partitionCount,
      'region': ?region,
      'replicationFactor': ?replicationFactor,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TopicTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeOptionalInput(map['configs'], pulumi.decodeString),
      configsActual: pulumi.decodeOptionalInput(
        map['configsActual'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeOptionalInput(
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
