// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info.dart';
import 'cluster_client_authentication.dart';
import 'cluster_configuration_info.dart';
import 'cluster_encryption_info.dart';
import 'cluster_logging_info.dart';
import 'cluster_open_monitoring.dart';
import 'cluster_rebalancing.dart';

/// {@template pulumi_msk_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_msk_cluster_cluster_args_doc}
class const ClusterArgs({
  /// Configuration block for the broker nodes of the Kafka cluster. See `brokerNodeGroupInfo` Block below.
  required final pulumi.Input<ClusterBrokerNodeGroupInfo> brokerNodeGroupInfo,

  /// Configuration block for specifying a client authentication. See `clientAuthentication` Block below.
  final pulumi.Input<ClusterClientAuthentication?>? clientAuthentication,

  /// Name of the MSK cluster.
  final pulumi.Input<String?>? clusterName,

  /// Configuration block for specifying an MSK Configuration to attach to Kafka brokers. See `configurationInfo` Block below.
  final pulumi.Input<ClusterConfigurationInfo?>? configurationInfo,

  /// Configuration block for specifying encryption. See `encryptionInfo` Block below.
  final pulumi.Input<ClusterEncryptionInfo?>? encryptionInfo,

  /// Desired enhanced MSK CloudWatch monitoring level. See [Monitoring Amazon MSK with Amazon CloudWatch](https://docs.aws.amazon.com/msk/latest/developerguide/monitoring.html).
  final pulumi.Input<String?>? enhancedMonitoring,

  /// Desired Kafka software version.
  required final pulumi.Input<String> kafkaVersion,

  /// Configuration block for streaming broker logs to Cloudwatch/S3/Kinesis Firehose. See `loggingInfo` Block below.
  final pulumi.Input<ClusterLoggingInfo?>? loggingInfo,

  /// Desired total number of broker nodes in the kafka cluster. It must be a multiple of the number of specified client subnets.
  required final pulumi.Input<int> numberOfBrokerNodes,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerNodeGroupInfo':
          pulumi.Input.mapInputValue<
            ClusterBrokerNodeGroupInfo,
            Map<String, dynamic>
          >(brokerNodeGroupInfo, (value) => value.toMap()),
      'clientAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClientAuthentication,
            Map<String, dynamic>
          >(clientAuthentication, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigurationInfo,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'encryptionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEncryptionInfo,
            Map<String, dynamic>
          >(encryptionInfo, (value) => value.toMap()),
      'enhancedMonitoring': ?enhancedMonitoring,
      'kafkaVersion': kafkaVersion,
      'loggingInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterLoggingInfo,
            Map<String, dynamic>
          >(loggingInfo, (value) => value.toMap()),
      'numberOfBrokerNodes': numberOfBrokerNodes,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerNodeGroupInfo: pulumi.decodeObjectInput(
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
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ClusterConfigurationInfo.fromMap,
      ),
      encryptionInfo: pulumi.decodeOptionalObjectInput(
        map['encryptionInfo'],
        ClusterEncryptionInfo.fromMap,
      ),
      enhancedMonitoring: pulumi.decodeOptionalInput(
        map['enhancedMonitoring'],
        pulumi.decodeString,
      ),
      kafkaVersion: pulumi.decodeInput(
        map['kafkaVersion'],
        pulumi.decodeString,
      ),
      loggingInfo: pulumi.decodeOptionalObjectInput(
        map['loggingInfo'],
        ClusterLoggingInfo.fromMap,
      ),
      numberOfBrokerNodes: pulumi.decodeInput(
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
    );
  }
}
