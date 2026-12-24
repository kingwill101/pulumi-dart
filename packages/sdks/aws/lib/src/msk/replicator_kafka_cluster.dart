// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_kafka_cluster_amazon_msk_cluster.dart';
import 'replicator_kafka_cluster_apache_kafka_cluster.dart';
import 'replicator_kafka_cluster_client_authentication.dart';
import 'replicator_kafka_cluster_encryption_in_transit.dart';
import 'replicator_kafka_cluster_vpc_config.dart';

class const ReplicatorKafkaCluster({
  /// Details of an Amazon MSK cluster. Exactly one of `amazonMskCluster` or `apacheKafkaCluster` must be specified. See `amazonMskCluster` Block below.
  final pulumi.Input<ReplicatorKafkaClusterAmazonMskCluster?>? amazonMskCluster,

  /// Details of a self-managed or on-premises Apache Kafka cluster. Exactly one of `amazonMskCluster` or `apacheKafkaCluster` must be specified. See `apacheKafkaCluster` Block below.
  final pulumi.Input<ReplicatorKafkaClusterApacheKafkaCluster?>?
  apacheKafkaCluster,

  /// Details of the client authentication used by the Kafka cluster. Only valid for an `apacheKafkaCluster`. See `clientAuthentication` Block below.
  final pulumi.Input<ReplicatorKafkaClusterClientAuthentication?>?
  clientAuthentication,

  /// Details of encryption in transit to the Kafka cluster. Only valid for an `apacheKafkaCluster`. TLS encryption in transit is always applied to an `apacheKafkaCluster`; this block is only required to supply a custom root CA chain (for a cluster using a private or self-signed certificate). See `encryptionInTransit` Block below.
  final pulumi.Input<ReplicatorKafkaClusterEncryptionInTransit?>?
  encryptionInTransit,

  /// Details of an Amazon VPC which has network connectivity to the Kafka cluster. Provide this on the `amazonMskCluster` entry only; the replicator reaches the Apache Kafka cluster through that VPC. See `vpcConfig` Block below.
  final pulumi.Input<ReplicatorKafkaClusterVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonMskCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterAmazonMskCluster,
            Map<String, dynamic>
          >(amazonMskCluster, (value) => value.toMap()),
      'apacheKafkaCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterApacheKafkaCluster,
            Map<String, dynamic>
          >(apacheKafkaCluster, (value) => value.toMap()),
      'clientAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterClientAuthentication,
            Map<String, dynamic>
          >(clientAuthentication, (value) => value.toMap()),
      'encryptionInTransit':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterEncryptionInTransit,
            Map<String, dynamic>
          >(encryptionInTransit, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonMskCluster: pulumi.decodeOptionalObjectInput(
        map['amazonMskCluster'],
        ReplicatorKafkaClusterAmazonMskCluster.fromMap,
      ),
      apacheKafkaCluster: pulumi.decodeOptionalObjectInput(
        map['apacheKafkaCluster'],
        ReplicatorKafkaClusterApacheKafkaCluster.fromMap,
      ),
      clientAuthentication: pulumi.decodeOptionalObjectInput(
        map['clientAuthentication'],
        ReplicatorKafkaClusterClientAuthentication.fromMap,
      ),
      encryptionInTransit: pulumi.decodeOptionalObjectInput(
        map['encryptionInTransit'],
        ReplicatorKafkaClusterEncryptionInTransit.fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        ReplicatorKafkaClusterVpcConfig.fromMap,
      ),
    );
  }
}
