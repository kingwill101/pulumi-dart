// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config_entity.dart';
import 'sccluster_byok_entity.dart';
import 'sccluster_network_environment_entity.dart';

/// Spec of the cluster record
class const SCClusterSpecEntity({
  /// The Kafka API cluster endpoint
  final pulumi.Input<String?>? apiEndpoint,

  /// The availability zone configuration of the cluster
  final pulumi.Input<String?>? availability,

  /// Specification of the cluster byok
  final pulumi.Input<SCClusterByokEntity?>? byok,

  /// The cloud service provider
  final pulumi.Input<String?>? cloud,

  /// Specification of the cluster configuration
  final pulumi.Input<ClusterConfigEntity?>? config,

  /// Specification of the cluster environment
  final pulumi.Input<SCClusterNetworkEnvironmentEntity?>? environment,

  /// The cluster HTTP request URL.
  final pulumi.Input<String?>? httpEndpoint,

  /// The bootstrap endpoint used by Kafka clients to connect to the cluster
  final pulumi.Input<String?>? kafkaBootstrapEndpoint,

  /// The name of the cluster
  final pulumi.Input<String?>? name,

  /// Specification of the cluster network
  final pulumi.Input<SCClusterNetworkEnvironmentEntity?>? network,

  /// Stream governance configuration
  final pulumi.Input<dynamic>? package,

  /// The cloud service provider region
  final pulumi.Input<String?>? region,

  /// type of zone availability
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'availability': ?availability,
      'byok':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterByokEntity,
            Map<String, dynamic>
          >(byok, (value) => value.toMap()),
      'cloud': ?cloud,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigEntity,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterNetworkEnvironmentEntity,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'httpEndpoint': ?httpEndpoint,
      'kafkaBootstrapEndpoint': ?kafkaBootstrapEndpoint,
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterNetworkEnvironmentEntity,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'package': ?package,
      'region': ?region,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptionalInput(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      availability: pulumi.decodeOptionalInput(
        map['availability'],
        pulumi.decodeString,
      ),
      byok: pulumi.decodeOptionalObjectInput(
        map['byok'],
        SCClusterByokEntity.fromMap,
      ),
      cloud: pulumi.decodeOptionalInput(map['cloud'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ClusterConfigEntity.fromMap,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        SCClusterNetworkEnvironmentEntity.fromMap,
      ),
      httpEndpoint: pulumi.decodeOptionalInput(
        map['httpEndpoint'],
        pulumi.decodeString,
      ),
      kafkaBootstrapEndpoint: pulumi.decodeOptionalInput(
        map['kafkaBootstrapEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        SCClusterNetworkEnvironmentEntity.fromMap,
      ),
      package: pulumi.decodeOptionalInput(map['package'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
