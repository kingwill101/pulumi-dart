// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTopic.
class const GetTopicResult({
  /// ARN of the MSK topic.
  final String? arn,
  final String? clusterArn,

  /// Aggregated Kafka configuration in JSON format for the topic.
  final String? configs,
  final String? name,

  /// Number of partitions for the topic.
  final int? partitionCount,
  final String? region,

  /// Replication factor for the topic.
  final int? replicationFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterArn': ?clusterArn,
      'configs': ?configs,
      'name': ?name,
      'partitionCount': ?partitionCount,
      'region': ?region,
      'replicationFactor': ?replicationFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      clusterArn: pulumi.decodeOptional(map['clusterArn'], pulumi.decodeString),
      configs: pulumi.decodeOptional(map['configs'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptional(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeOptional(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
    );
  }
}
