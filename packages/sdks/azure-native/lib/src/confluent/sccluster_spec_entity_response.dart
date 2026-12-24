// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config_entity_response.dart';
import 'sccluster_byok_entity_response.dart';
import 'sccluster_network_environment_entity_response.dart';

/// Spec of the cluster record
class const SCClusterSpecEntityResponse({
  /// The Kafka API cluster endpoint
  final pulumi.Input<String?>? apiEndpoint,

  /// The availability zone configuration of the cluster
  final pulumi.Input<String?>? availability,

  /// Specification of the cluster byok
  final pulumi.Input<SCClusterByokEntityResponse?>? byok,

  /// The cloud service provider
  final pulumi.Input<String?>? cloud,

  /// Specification of the cluster configuration
  final pulumi.Input<ClusterConfigEntityResponse?>? config,

  /// Specification of the cluster environment
  final pulumi.Input<SCClusterNetworkEnvironmentEntityResponse?>? environment,

  /// The cluster HTTP request URL.
  final pulumi.Input<String?>? httpEndpoint,

  /// The bootstrap endpoint used by Kafka clients to connect to the cluster
  final pulumi.Input<String?>? kafkaBootstrapEndpoint,

  /// The name of the cluster
  final pulumi.Input<String?>? name,

  /// Specification of the cluster network
  final pulumi.Input<SCClusterNetworkEnvironmentEntityResponse?>? network,

  /// Stream governance configuration
  final pulumi.Input<String?>? package,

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
            SCClusterByokEntityResponse,
            Map<String, dynamic>
          >(byok, (value) => value.toMap()),
      'cloud': ?cloud,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigEntityResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterNetworkEnvironmentEntityResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'httpEndpoint': ?httpEndpoint,
      'kafkaBootstrapEndpoint': ?kafkaBootstrapEndpoint,
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterNetworkEnvironmentEntityResponse,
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
        SCClusterByokEntityResponse.fromMap,
      ),
      cloud: pulumi.decodeOptionalInput(map['cloud'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ClusterConfigEntityResponse.fromMap,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        SCClusterNetworkEnvironmentEntityResponse.fromMap,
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
        SCClusterNetworkEnvironmentEntityResponse.fromMap,
      ),
      package: pulumi.decodeOptionalInput(map['package'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
