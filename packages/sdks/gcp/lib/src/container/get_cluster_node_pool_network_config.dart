// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_network_config_additional_node_network_config.dart';
import 'get_cluster_node_pool_network_config_additional_pod_network_config.dart';
import 'get_cluster_node_pool_network_config_network_performance_config.dart';
import 'get_cluster_node_pool_network_config_pod_cidr_overprovision_config.dart';

class const GetClusterNodePoolNetworkConfig({
  /// The accelerator network profile to use for this node pool.
  required final pulumi.Input<String> acceleratorNetworkProfile,

  /// We specify the additional node networks for this node pool using this list. Each node network corresponds to an additional interface
  required final pulumi.Input<
    List<GetClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig>
  >
  additionalNodeNetworkConfigs,

  /// We specify the additional pod networks for this node pool using this list. Each pod network corresponds to an additional alias IP range for the node
  required final pulumi.Input<
    List<GetClusterNodePoolNetworkConfigAdditionalPodNetworkConfig>
  >
  additionalPodNetworkConfigs,

  /// Whether to create a new range for pod IPs in this node pool. Defaults are provided for podRange and podIpv4CidrBlock if they are not specified.
  required final pulumi.Input<bool> createPodRange,

  /// Whether nodes have internal IP addresses only.
  required final pulumi.Input<bool> enablePrivateNodes,

  /// Network bandwidth tier configuration.
  required final pulumi.Input<
    List<GetClusterNodePoolNetworkConfigNetworkPerformanceConfig>
  >
  networkPerformanceConfigs,

  /// Configuration for node-pool level pod cidr overprovision. If not set, the cluster level setting will be inherited
  required final pulumi.Input<
    List<GetClusterNodePoolNetworkConfigPodCidrOverprovisionConfig>
  >
  podCidrOverprovisionConfigs,

  /// The IP address range for pod IPs in this node pool. Only applicable if createPodRange is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) to pick a specific range to use.
  required final pulumi.Input<String> podIpv4CidrBlock,

  /// The ID of the secondary range for pod IPs. If createPodRange is true, this ID is used for the new range. If createPodRange is false, uses an existing secondary range with this ID.
  required final pulumi.Input<String> podRange,

  /// The subnetwork name/path for the node pool. Format: subnetwork or projects/{project}/regions/{region}/subnetworks/{subnetwork}. This value may be specified via the nested networkConfig block (setting this attribute directly is supported for backward compatibility). Once created the node pool's subnetwork is immutable. If not set, the provider/API will choose the subnetwork (e.g. based on IP utilization) and report it here.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorNetworkProfile': acceleratorNetworkProfile,
      'additionalNodeNetworkConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            additionalNodeNetworkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalPodNetworkConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNetworkConfigAdditionalPodNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            additionalPodNetworkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNetworkConfigAdditionalPodNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createPodRange': createPodRange,
      'enablePrivateNodes': enablePrivateNodes,
      'networkPerformanceConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNetworkConfigNetworkPerformanceConfig>,
            List<Map<String, dynamic>>
          >(
            networkPerformanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNetworkConfigNetworkPerformanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podCidrOverprovisionConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNetworkConfigPodCidrOverprovisionConfig>,
            List<Map<String, dynamic>>
          >(
            podCidrOverprovisionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNetworkConfigPodCidrOverprovisionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podIpv4CidrBlock': podIpv4CidrBlock,
      'podRange': podRange,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorNetworkProfile: pulumi.decodeInput(
        map['acceleratorNetworkProfile'],
        pulumi.decodeString,
      ),
      additionalNodeNetworkConfigs: pulumi.decodeInput(
        map['additionalNodeNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig.fromMap,
        ),
      ),
      additionalPodNetworkConfigs: pulumi.decodeInput(
        map['additionalPodNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNetworkConfigAdditionalPodNetworkConfig.fromMap,
        ),
      ),
      createPodRange: pulumi.decodeInput(
        map['createPodRange'],
        pulumi.decodeBool,
      ),
      enablePrivateNodes: pulumi.decodeInput(
        map['enablePrivateNodes'],
        pulumi.decodeBool,
      ),
      networkPerformanceConfigs: pulumi.decodeInput(
        map['networkPerformanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNetworkConfigNetworkPerformanceConfig.fromMap,
        ),
      ),
      podCidrOverprovisionConfigs: pulumi.decodeInput(
        map['podCidrOverprovisionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNetworkConfigPodCidrOverprovisionConfig.fromMap,
        ),
      ),
      podIpv4CidrBlock: pulumi.decodeInput(
        map['podIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      podRange: pulumi.decodeInput(map['podRange'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
