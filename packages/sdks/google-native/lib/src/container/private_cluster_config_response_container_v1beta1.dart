// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_cluster_master_global_access_config_response_container_v1beta1.dart';

/// Configuration options for private clusters.
class const PrivateClusterConfigResponseContainerV1beta1({
  /// Whether the master's internal IP address is used as the cluster endpoint.
  required final pulumi.Input<bool> enablePrivateEndpoint,

  /// Whether nodes have internal IP addresses only. If enabled, all nodes are given only RFC 1918 private addresses and communicate with the master via private networking.
  required final pulumi.Input<bool> enablePrivateNodes,

  /// Controls master global access settings.
  required final pulumi.Input<
    PrivateClusterMasterGlobalAccessConfigResponseContainerV1beta1
  >
  masterGlobalAccessConfig,

  /// The IP range in CIDR notation to use for the hosted master network. This range will be used for assigning internal IP addresses to the master or set of masters, as well as the ILB VIP. This range must not overlap with any other ranges in use within the cluster's network.
  required final pulumi.Input<String> masterIpv4CidrBlock,

  /// The peering name in the customer VPC used by this cluster.
  required final pulumi.Input<String> peeringName,

  /// The internal IP address of this cluster's master endpoint.
  required final pulumi.Input<String> privateEndpoint,

  /// Subnet to provision the master's private endpoint during cluster creation. Specified in projects/*/regions/*/subnetworks/* format.
  required final pulumi.Input<String> privateEndpointSubnetwork,

  /// The external IP address of this cluster's master endpoint.
  required final pulumi.Input<String> publicEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateEndpoint': enablePrivateEndpoint,
      'enablePrivateNodes': enablePrivateNodes,
      'masterGlobalAccessConfig':
          pulumi.Input.mapInputValue<
            PrivateClusterMasterGlobalAccessConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(masterGlobalAccessConfig, (value) => value.toMap()),
      'masterIpv4CidrBlock': masterIpv4CidrBlock,
      'peeringName': peeringName,
      'privateEndpoint': privateEndpoint,
      'privateEndpointSubnetwork': privateEndpointSubnetwork,
      'publicEndpoint': publicEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateEndpoint: pulumi.decodeInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      enablePrivateNodes: pulumi.decodeInput(
        map['enablePrivateNodes'],
        pulumi.decodeBool,
      ),
      masterGlobalAccessConfig: pulumi.decodeObjectInput(
        map['masterGlobalAccessConfig'],
        PrivateClusterMasterGlobalAccessConfigResponseContainerV1beta1.fromMap,
      ),
      masterIpv4CidrBlock: pulumi.decodeInput(
        map['masterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeInput(
        map['privateEndpoint'],
        pulumi.decodeString,
      ),
      privateEndpointSubnetwork: pulumi.decodeInput(
        map['privateEndpointSubnetwork'],
        pulumi.decodeString,
      ),
      publicEndpoint: pulumi.decodeInput(
        map['publicEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
