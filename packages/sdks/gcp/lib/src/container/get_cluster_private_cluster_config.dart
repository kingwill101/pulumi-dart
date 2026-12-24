// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_private_cluster_config_master_global_access_config.dart';

class const GetClusterPrivateClusterConfig({
  /// When true, the cluster's private endpoint is used as the cluster endpoint and access through the public endpoint is disabled. When false, either endpoint can be used.
  required final pulumi.Input<bool> enablePrivateEndpoint,

  /// Enables the private cluster feature, creating a private endpoint on the cluster. In a private cluster, nodes only have RFC 1918 private addresses and communicate with the master's private endpoint via private networking.
  required final pulumi.Input<bool> enablePrivateNodes,

  /// Controls cluster master global access settings.
  required final pulumi.Input<
    List<GetClusterPrivateClusterConfigMasterGlobalAccessConfig>
  >
  masterGlobalAccessConfigs,

  /// The IP range in CIDR notation to use for the hosted master network. This range will be used for assigning private IP addresses to the cluster master(s) and the ILB VIP. This range must not overlap with any other ranges in use within the cluster's network, and it must be a /28 subnet. See Private Cluster Limitations for more details. This field only applies to private clusters, when enablePrivateNodes is true. On GKE versions 1.29 and later, this field is optional when privateEndpointSubnetwork is specified. It is also optional for Autopilot clusters.
  required final pulumi.Input<String> masterIpv4CidrBlock,

  /// The name of the peering between this cluster and the Google owned VPC.
  required final pulumi.Input<String> peeringName,

  /// The internal IP address of this cluster's master endpoint.
  required final pulumi.Input<String> privateEndpoint,

  /// Subnetwork in cluster's network where master's endpoint will be provisioned.
  required final pulumi.Input<String> privateEndpointSubnetwork,

  /// The external IP address of this cluster's master endpoint.
  required final pulumi.Input<String> publicEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateEndpoint': enablePrivateEndpoint,
      'enablePrivateNodes': enablePrivateNodes,
      'masterGlobalAccessConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterPrivateClusterConfigMasterGlobalAccessConfig>,
            List<Map<String, dynamic>>
          >(
            masterGlobalAccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterPrivateClusterConfigMasterGlobalAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      masterGlobalAccessConfigs: pulumi.decodeInput(
        map['masterGlobalAccessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterPrivateClusterConfigMasterGlobalAccessConfig.fromMap,
        ),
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
