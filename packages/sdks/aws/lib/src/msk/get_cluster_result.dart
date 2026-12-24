// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// ARN of the MSK cluster.
  final String? arn,

  /// Comma separated list of one or more hostname:port pairs of kafka brokers suitable to bootstrap connectivity to the kafka cluster. Contains a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `PLAINTEXT` or `TLS_PLAINTEXT`. The resource sorts values alphabetically. AWS may not always return all endpoints so this value is not guaranteed to be stable across applies.
  final String? bootstrapBrokers,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.iam` is set to `true` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersPublicSaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.scram` is set to `true` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersPublicSaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersPublicTls,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.iam` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersSaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.scram` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersSaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final String? bootstrapBrokersTls,

  /// Configuration block for the broker nodes of the Kafka cluster. See `brokerNodeGroupInfo` Block for details.
  final List<GetClusterBrokerNodeGroupInfo>? brokerNodeGroupInfos,
  final String? clusterName,

  /// UUID of the MSK cluster, for use in IAM policies.
  final String? clusterUuid,

  /// Status indicating whether Amazon MSK requires customer action for the cluster. Valid values are `NONE`, `ACTION_RECOMMENDED`, and `CRITICAL_ACTION_REQUIRED`.
  final String? customerActionStatus,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Apache Kafka version.
  final String? kafkaVersion,

  /// Number of broker nodes in the cluster.
  final int? numberOfBrokerNodes,
  final String? region,

  /// Map of key-value pairs assigned to the cluster.
  final Map<String, String>? tags,

  /// Comma separated list of one or more hostname:port pairs to use to connect to the Apache Zookeeper cluster. The returned values are sorted alphabetically. The AWS API may not return all endpoints, so this value is not guaranteed to be stable across applies.
  final String? zookeeperConnectString,

  /// Comma separated list of one or more hostname:port pairs to use to connect to the Apache Zookeeper cluster via TLS. The returned values are sorted alphabetically. The AWS API may not return all endpoints, so this value is not guaranteed to be stable across applies.
  final String? zookeeperConnectStringTls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bootstrapBrokers': ?bootstrapBrokers,
      'bootstrapBrokersPublicSaslIam': ?bootstrapBrokersPublicSaslIam,
      'bootstrapBrokersPublicSaslScram': ?bootstrapBrokersPublicSaslScram,
      'bootstrapBrokersPublicTls': ?bootstrapBrokersPublicTls,
      'bootstrapBrokersSaslIam': ?bootstrapBrokersSaslIam,
      'bootstrapBrokersSaslScram': ?bootstrapBrokersSaslScram,
      'bootstrapBrokersTls': ?bootstrapBrokersTls,
      'brokerNodeGroupInfos': ?switch (brokerNodeGroupInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterBrokerNodeGroupInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterName': ?clusterName,
      'clusterUuid': ?clusterUuid,
      'customerActionStatus': ?customerActionStatus,
      'id': ?id,
      'kafkaVersion': ?kafkaVersion,
      'numberOfBrokerNodes': ?numberOfBrokerNodes,
      'region': ?region,
      'tags': ?tags,
      'zookeeperConnectString': ?zookeeperConnectString,
      'zookeeperConnectStringTls': ?zookeeperConnectStringTls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bootstrapBrokers: pulumi.decodeOptional(
        map['bootstrapBrokers'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslIam: pulumi.decodeOptional(
        map['bootstrapBrokersPublicSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslScram: pulumi.decodeOptional(
        map['bootstrapBrokersPublicSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicTls: pulumi.decodeOptional(
        map['bootstrapBrokersPublicTls'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslIam: pulumi.decodeOptional(
        map['bootstrapBrokersSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslScram: pulumi.decodeOptional(
        map['bootstrapBrokersSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersTls: pulumi.decodeOptional(
        map['bootstrapBrokersTls'],
        pulumi.decodeString,
      ),
      brokerNodeGroupInfos: pulumi.decodeOptional(
        map['brokerNodeGroupInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfo.fromMap,
        ),
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUuid: pulumi.decodeOptional(
        map['clusterUuid'],
        pulumi.decodeString,
      ),
      customerActionStatus: pulumi.decodeOptional(
        map['customerActionStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kafkaVersion: pulumi.decodeOptional(
        map['kafkaVersion'],
        pulumi.decodeString,
      ),
      numberOfBrokerNodes: pulumi.decodeOptional(
        map['numberOfBrokerNodes'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zookeeperConnectString: pulumi.decodeOptional(
        map['zookeeperConnectString'],
        pulumi.decodeString,
      ),
      zookeeperConnectStringTls: pulumi.decodeOptional(
        map['zookeeperConnectStringTls'],
        pulumi.decodeString,
      ),
    );
  }
}
