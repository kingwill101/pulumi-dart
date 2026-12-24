// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info.dart';
import 'cluster_client_authentication.dart';
import 'cluster_configuration_info.dart';
import 'cluster_encryption_info.dart';
import 'cluster_logging_info.dart';
import 'cluster_open_monitoring.dart';
import 'cluster_rebalancing.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// ARN of the MSK cluster.
  final pulumi.Input<String?>? arn,

  /// Comma separated list of one or more hostname:port pairs of kafka brokers suitable to bootstrap connectivity to the kafka cluster. Contains a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `PLAINTEXT` or `TLS_PLAINTEXT`. The resource sorts values alphabetically. AWS may not always return all endpoints so this value is not guaranteed to be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokers,

  /// One or more IPv6 DNS names (or IP addresses) and plaintext port pairs. For example, `2001:db8:1234:1a00:*:80,2001:db8:1234:1a02:*:80,2001:db8:1234:1a04:*:80`. This attribute will have a value if the cluster is configured with `broker_node_group_info.0.connectivity_info.0.network_type` set to `DUAL` and `encryption_info.0.encryption_in_transit.0.client_broker` is set to `PLAINTEXT` or `TLS_PLAINTEXT`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersIpv6,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9198`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.iam` is set to `true` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersPublicSaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9196`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.scram` is set to `true` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersPublicSaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs. For example, `b-1-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194,b-2-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194,b-3-public.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9194`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `broker_node_group_info.0.connectivity_info.0.public_access.0.type` is set to `SERVICE_PROVIDED_EIPS` and the cluster fulfill all other requirements for public access. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersPublicTls,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9098`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.iam` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersSaslIam,

  /// One or more IPv6 DNS names (or IP addresses) and SASL IAM port pairs. This attribute will have a value if the cluster is configured with `broker_node_group_info.0.connectivity_info.0.network_type` set to `DUAL` and `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.iam` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersSaslIamIpv6,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9096`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.scram` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersSaslScram,

  /// One or more IPv6 DNS names (or IP addresses) and SASL SCRAM port pairs. This attribute will have a value if the cluster is configured with `broker_node_group_info.0.connectivity_info.0.network_type` set to `DUAL` and `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS` and `client_authentication.0.sasl.0.scram` is set to `true`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersSaslScramIpv6,

  /// One or more DNS names (or IP addresses) and TLS port pairs. For example, `b-1.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094,b-2.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094,b-3.exampleClusterName.abcde.c2.kafka.us-east-1.amazonaws.com:9094`. This attribute will have a value if `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersTls,

  /// One or more IPv6 DNS names (or IP addresses) and TLS port pairs. This attribute will have a value if the cluster is configured with `broker_node_group_info.0.connectivity_info.0.network_type` set to `DUAL` and `encryption_info.0.encryption_in_transit.0.client_broker` is set to `TLS_PLAINTEXT` or `TLS`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersTlsIpv6,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs for VPC connectivity. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersVpcConnectivitySaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs for VPC connectivity. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersVpcConnectivitySaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs for VPC connectivity. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersVpcConnectivityTls,

  /// Configuration block for the broker nodes of the Kafka cluster. See `brokerNodeGroupInfo` Block below.
  final pulumi.Input<ClusterBrokerNodeGroupInfo?>? brokerNodeGroupInfo,

  /// Configuration block for specifying a client authentication. See `clientAuthentication` Block below.
  final pulumi.Input<ClusterClientAuthentication?>? clientAuthentication,

  /// Name of the MSK cluster.
  final pulumi.Input<String?>? clusterName,

  /// UUID of the MSK cluster, for use in IAM policies.
  final pulumi.Input<String?>? clusterUuid,

  /// Configuration block for specifying an MSK Configuration to attach to Kafka brokers. See `configurationInfo` Block below.
  final pulumi.Input<ClusterConfigurationInfo?>? configurationInfo,

  /// Current version of the MSK Cluster used for updates, e.g., `K13V1IB3VIYZZH`
  final pulumi.Input<String?>? currentVersion,

  /// Status indicating whether Amazon MSK requires customer action for the cluster. Valid values are `NONE`, `ACTION_RECOMMENDED`, and `CRITICAL_ACTION_REQUIRED`.
  final pulumi.Input<String?>? customerActionStatus,

  /// Configuration block for specifying encryption. See `encryptionInfo` Block below.
  final pulumi.Input<ClusterEncryptionInfo?>? encryptionInfo,

  /// Desired enhanced MSK CloudWatch monitoring level. See [Monitoring Amazon MSK with Amazon CloudWatch](https://docs.aws.amazon.com/msk/latest/developerguide/monitoring.html).
  final pulumi.Input<String?>? enhancedMonitoring,

  /// Desired Kafka software version.
  final pulumi.Input<String?>? kafkaVersion,

  /// Configuration block for streaming broker logs to Cloudwatch/S3/Kinesis Firehose. See `loggingInfo` Block below.
  final pulumi.Input<ClusterLoggingInfo?>? loggingInfo,

  /// Desired total number of broker nodes in the kafka cluster. It must be a multiple of the number of specified client subnets.
  final pulumi.Input<int?>? numberOfBrokerNodes,

  /// Configuration block for JMX and Node monitoring for the MSK cluster. See `openMonitoring` Block below.
  final pulumi.Input<ClusterOpenMonitoring?>? openMonitoring,

  /// Configuration block for intelligent rebalancing. See `rebalancing` Block below. Only applicable to MSK Provisioned clusters with Express brokers.
  final pulumi.Input<ClusterRebalancing?>? rebalancing,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Controls storage mode for supported storage tiers. Valid values are: `LOCAL` or `TIERED`.
  final pulumi.Input<String?>? storageMode,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Comma separated list of one or more hostname:port pairs to use to connect to the Apache Zookeeper cluster. The returned values are sorted alphabetically. The AWS API may not return all endpoints, so this value is not guaranteed to be stable across applies.
  final pulumi.Input<String?>? zookeeperConnectString,

  /// Comma separated list of one or more hostname:port pairs to use to connect to the Apache Zookeeper cluster via TLS. The returned values are sorted alphabetically. The AWS API may not return all endpoints, so this value is not guaranteed to be stable across applies.
  final pulumi.Input<String?>? zookeeperConnectStringTls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bootstrapBrokers': ?bootstrapBrokers,
      'bootstrapBrokersIpv6': ?bootstrapBrokersIpv6,
      'bootstrapBrokersPublicSaslIam': ?bootstrapBrokersPublicSaslIam,
      'bootstrapBrokersPublicSaslScram': ?bootstrapBrokersPublicSaslScram,
      'bootstrapBrokersPublicTls': ?bootstrapBrokersPublicTls,
      'bootstrapBrokersSaslIam': ?bootstrapBrokersSaslIam,
      'bootstrapBrokersSaslIamIpv6': ?bootstrapBrokersSaslIamIpv6,
      'bootstrapBrokersSaslScram': ?bootstrapBrokersSaslScram,
      'bootstrapBrokersSaslScramIpv6': ?bootstrapBrokersSaslScramIpv6,
      'bootstrapBrokersTls': ?bootstrapBrokersTls,
      'bootstrapBrokersTlsIpv6': ?bootstrapBrokersTlsIpv6,
      'bootstrapBrokersVpcConnectivitySaslIam':
          ?bootstrapBrokersVpcConnectivitySaslIam,
      'bootstrapBrokersVpcConnectivitySaslScram':
          ?bootstrapBrokersVpcConnectivitySaslScram,
      'bootstrapBrokersVpcConnectivityTls': ?bootstrapBrokersVpcConnectivityTls,
      'brokerNodeGroupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfo,
            Map<String, dynamic>
          >(brokerNodeGroupInfo, (value) => value.toMap()),
      'clientAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClientAuthentication,
            Map<String, dynamic>
          >(clientAuthentication, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'clusterUuid': ?clusterUuid,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigurationInfo,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'currentVersion': ?currentVersion,
      'customerActionStatus': ?customerActionStatus,
      'encryptionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEncryptionInfo,
            Map<String, dynamic>
          >(encryptionInfo, (value) => value.toMap()),
      'enhancedMonitoring': ?enhancedMonitoring,
      'kafkaVersion': ?kafkaVersion,
      'loggingInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterLoggingInfo,
            Map<String, dynamic>
          >(loggingInfo, (value) => value.toMap()),
      'numberOfBrokerNodes': ?numberOfBrokerNodes,
      'openMonitoring':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOpenMonitoring,
            Map<String, dynamic>
          >(openMonitoring, (value) => value.toMap()),
      'rebalancing':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterRebalancing,
            Map<String, dynamic>
          >(rebalancing, (value) => value.toMap()),
      'region': ?region,
      'storageMode': ?storageMode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'zookeeperConnectString': ?zookeeperConnectString,
      'zookeeperConnectStringTls': ?zookeeperConnectStringTls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bootstrapBrokers: pulumi.decodeOptionalInput(
        map['bootstrapBrokers'],
        pulumi.decodeString,
      ),
      bootstrapBrokersIpv6: pulumi.decodeOptionalInput(
        map['bootstrapBrokersIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslIam: pulumi.decodeOptionalInput(
        map['bootstrapBrokersPublicSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslScram: pulumi.decodeOptionalInput(
        map['bootstrapBrokersPublicSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicTls: pulumi.decodeOptionalInput(
        map['bootstrapBrokersPublicTls'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslIam: pulumi.decodeOptionalInput(
        map['bootstrapBrokersSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslIamIpv6: pulumi.decodeOptionalInput(
        map['bootstrapBrokersSaslIamIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslScram: pulumi.decodeOptionalInput(
        map['bootstrapBrokersSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslScramIpv6: pulumi.decodeOptionalInput(
        map['bootstrapBrokersSaslScramIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersTls: pulumi.decodeOptionalInput(
        map['bootstrapBrokersTls'],
        pulumi.decodeString,
      ),
      bootstrapBrokersTlsIpv6: pulumi.decodeOptionalInput(
        map['bootstrapBrokersTlsIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivitySaslIam: pulumi.decodeOptionalInput(
        map['bootstrapBrokersVpcConnectivitySaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivitySaslScram: pulumi.decodeOptionalInput(
        map['bootstrapBrokersVpcConnectivitySaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivityTls: pulumi.decodeOptionalInput(
        map['bootstrapBrokersVpcConnectivityTls'],
        pulumi.decodeString,
      ),
      brokerNodeGroupInfo: pulumi.decodeOptionalObjectInput(
        map['brokerNodeGroupInfo'],
        ClusterBrokerNodeGroupInfo.fromMap,
      ),
      clientAuthentication: pulumi.decodeOptionalObjectInput(
        map['clientAuthentication'],
        ClusterClientAuthentication.fromMap,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUuid: pulumi.decodeOptionalInput(
        map['clusterUuid'],
        pulumi.decodeString,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ClusterConfigurationInfo.fromMap,
      ),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      customerActionStatus: pulumi.decodeOptionalInput(
        map['customerActionStatus'],
        pulumi.decodeString,
      ),
      encryptionInfo: pulumi.decodeOptionalObjectInput(
        map['encryptionInfo'],
        ClusterEncryptionInfo.fromMap,
      ),
      enhancedMonitoring: pulumi.decodeOptionalInput(
        map['enhancedMonitoring'],
        pulumi.decodeString,
      ),
      kafkaVersion: pulumi.decodeOptionalInput(
        map['kafkaVersion'],
        pulumi.decodeString,
      ),
      loggingInfo: pulumi.decodeOptionalObjectInput(
        map['loggingInfo'],
        ClusterLoggingInfo.fromMap,
      ),
      numberOfBrokerNodes: pulumi.decodeOptionalInput(
        map['numberOfBrokerNodes'],
        pulumi.decodeInt,
      ),
      openMonitoring: pulumi.decodeOptionalObjectInput(
        map['openMonitoring'],
        ClusterOpenMonitoring.fromMap,
      ),
      rebalancing: pulumi.decodeOptionalObjectInput(
        map['rebalancing'],
        ClusterRebalancing.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageMode: pulumi.decodeOptionalInput(
        map['storageMode'],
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
      zookeeperConnectString: pulumi.decodeOptionalInput(
        map['zookeeperConnectString'],
        pulumi.decodeString,
      ),
      zookeeperConnectStringTls: pulumi.decodeOptionalInput(
        map['zookeeperConnectStringTls'],
        pulumi.decodeString,
      ),
    );
  }
}
