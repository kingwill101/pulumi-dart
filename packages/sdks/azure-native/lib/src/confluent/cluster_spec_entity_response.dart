// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_byok_entity_response.dart';
import 'cluster_config_entity_response.dart';
import 'cluster_environment_entity_response.dart';
import 'cluster_network_entity_response.dart';

/// Spec of the cluster record
class const ClusterSpecEntityResponse({
  /// The Kafka API cluster endpoint
  final pulumi.Input<String?>? apiEndpoint,

  /// The availability zone configuration of the cluster
  final pulumi.Input<String?>? availability,

  /// Specification of the cluster
  final pulumi.Input<ClusterByokEntityResponse?>? byok,

  /// The cloud service provider
  final pulumi.Input<String?>? cloud,

  /// Specification of the cluster
  final pulumi.Input<ClusterConfigEntityResponse?>? config,

  /// The name of the cluster
  final pulumi.Input<String?>? displayName,

  /// Specification of the cluster
  final pulumi.Input<ClusterEnvironmentEntityResponse?>? environment,

  /// The cluster HTTP request URL.
  final pulumi.Input<String?>? httpEndpoint,

  /// The bootstrap endpoint used by Kafka clients to connect to the cluster
  final pulumi.Input<String?>? kafkaBootstrapEndpoint,

  /// Specification of the cluster
  final pulumi.Input<ClusterNetworkEntityResponse?>? network,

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
            ClusterByokEntityResponse,
            Map<String, dynamic>
          >(byok, (value) => value.toMap()),
      'cloud': ?cloud,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigEntityResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'displayName': ?displayName,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEnvironmentEntityResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'httpEndpoint': ?httpEndpoint,
      'kafkaBootstrapEndpoint': ?kafkaBootstrapEndpoint,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworkEntityResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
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
        ClusterByokEntityResponse.fromMap,
      ),
      cloud: pulumi.decodeOptionalInput(map['cloud'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ClusterConfigEntityResponse.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        ClusterEnvironmentEntityResponse.fromMap,
      ),
      httpEndpoint: pulumi.decodeOptionalInput(
        map['httpEndpoint'],
        pulumi.decodeString,
      ),
      kafkaBootstrapEndpoint: pulumi.decodeOptionalInput(
        map['kafkaBootstrapEndpoint'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        ClusterNetworkEntityResponse.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
