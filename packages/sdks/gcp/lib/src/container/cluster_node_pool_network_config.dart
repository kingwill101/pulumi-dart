// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_network_config_additional_node_network_config.dart';
import 'cluster_node_pool_network_config_additional_pod_network_config.dart';
import 'cluster_node_pool_network_config_network_performance_config.dart';
import 'cluster_node_pool_network_config_pod_cidr_overprovision_config.dart';

class const ClusterNodePoolNetworkConfig({
  /// The accelerator network profile to use for this node pool.
  final pulumi.Input<String?>? acceleratorNetworkProfile,

  /// We specify the additional node networks for this node pool using this list. Each node network corresponds to an additional interface
  final pulumi.Input<
    List<ClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig>?
  >?
  additionalNodeNetworkConfigs,

  /// We specify the additional pod networks for this node pool using this list. Each pod network corresponds to an additional alias IP range for the node
  final pulumi.Input<
    List<ClusterNodePoolNetworkConfigAdditionalPodNetworkConfig>?
  >?
  additionalPodNetworkConfigs,

  /// Whether to create a new range for pod IPs in this node pool. Defaults are provided for podRange and podIpv4CidrBlock if they are not specified.
  final pulumi.Input<bool?>? createPodRange,

  /// Whether nodes have internal IP addresses only.
  final pulumi.Input<bool?>? enablePrivateNodes,

  /// Network bandwidth tier configuration. Structure is documented below.
  final pulumi.Input<ClusterNodePoolNetworkConfigNetworkPerformanceConfig?>?
  networkPerformanceConfig,

  /// Configuration for node-pool level pod cidr overprovision. If not set, the cluster level setting will be inherited
  final pulumi.Input<ClusterNodePoolNetworkConfigPodCidrOverprovisionConfig?>?
  podCidrOverprovisionConfig,

  /// The IP address range for pod IPs in this node pool. Only applicable if createPodRange is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) to pick a specific range to use.
  final pulumi.Input<String?>? podIpv4CidrBlock,

  /// The ID of the secondary range for pod IPs. If createPodRange is true, this ID is used for the new range. If createPodRange is false, uses an existing secondary range with this ID.
  final pulumi.Input<String?>? podRange,

  /// The name or selfLink of the Google Compute Engine
  /// subnetwork in which the cluster's instances are launched.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorNetworkProfile': ?acceleratorNetworkProfile,
      'additionalNodeNetworkConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            additionalNodeNetworkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalPodNetworkConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodePoolNetworkConfigAdditionalPodNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            additionalPodNetworkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolNetworkConfigAdditionalPodNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createPodRange': ?createPodRange,
      'enablePrivateNodes': ?enablePrivateNodes,
      'networkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNetworkConfigNetworkPerformanceConfig,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'podCidrOverprovisionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNetworkConfigPodCidrOverprovisionConfig,
            Map<String, dynamic>
          >(podCidrOverprovisionConfig, (value) => value.toMap()),
      'podIpv4CidrBlock': ?podIpv4CidrBlock,
      'podRange': ?podRange,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorNetworkProfile: pulumi.decodeOptionalInput(
        map['acceleratorNetworkProfile'],
        pulumi.decodeString,
      ),
      additionalNodeNetworkConfigs: pulumi.decodeOptionalInput(
        map['additionalNodeNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig.fromMap,
        ),
      ),
      additionalPodNetworkConfigs: pulumi.decodeOptionalInput(
        map['additionalPodNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolNetworkConfigAdditionalPodNetworkConfig.fromMap,
        ),
      ),
      createPodRange: pulumi.decodeOptionalInput(
        map['createPodRange'],
        pulumi.decodeBool,
      ),
      enablePrivateNodes: pulumi.decodeOptionalInput(
        map['enablePrivateNodes'],
        pulumi.decodeBool,
      ),
      networkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceConfig'],
        ClusterNodePoolNetworkConfigNetworkPerformanceConfig.fromMap,
      ),
      podCidrOverprovisionConfig: pulumi.decodeOptionalObjectInput(
        map['podCidrOverprovisionConfig'],
        ClusterNodePoolNetworkConfigPodCidrOverprovisionConfig.fromMap,
      ),
      podIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['podIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      podRange: pulumi.decodeOptionalInput(
        map['podRange'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
