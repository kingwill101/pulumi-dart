// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_ip_allocation_policy_additional_ip_ranges_config.dart';
import 'get_cluster_ip_allocation_policy_additional_pod_ranges_config.dart';
import 'get_cluster_ip_allocation_policy_auto_ipam_config.dart';
import 'get_cluster_ip_allocation_policy_network_tier_config.dart';
import 'get_cluster_ip_allocation_policy_pod_cidr_overprovision_config.dart';

class const GetClusterIpAllocationPolicy({
  /// AdditionalIPRangesConfig is the configuration for individual additional subnetworks attached to the cluster
  required final pulumi.Input<
    List<GetClusterIpAllocationPolicyAdditionalIpRangesConfig>
  >
  additionalIpRangesConfigs,

  /// AdditionalPodRangesConfig is the configuration for additional pod secondary ranges supporting the ClusterUpdate message.
  required final pulumi.Input<
    List<GetClusterIpAllocationPolicyAdditionalPodRangesConfig>
  >
  additionalPodRangesConfigs,

  /// AutoIpamConfig contains all information related to Auto IPAM.
  required final pulumi.Input<List<GetClusterIpAllocationPolicyAutoIpamConfig>>
  autoIpamConfigs,

  /// The IP address range for the cluster pod IPs. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) from the RFC-1918 private networks (e.g. 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16) to pick a specific range to use.
  required final pulumi.Input<String> clusterIpv4CidrBlock,

  /// The name of the existing secondary range in the cluster's subnetwork to use for pod IP addresses. Alternatively, clusterIpv4CidrBlock can be used to automatically create a GKE-managed one.
  required final pulumi.Input<String> clusterSecondaryRangeName,

  /// Used to determine the default network tier for external IP addresses on cluster resources, such as node pools and load balancers.
  required final pulumi.Input<
    List<GetClusterIpAllocationPolicyNetworkTierConfig>
  >
  networkTierConfigs,

  /// Configuration for cluster level pod cidr overprovision. Default is disabled=false.
  required final pulumi.Input<
    List<GetClusterIpAllocationPolicyPodCidrOverprovisionConfig>
  >
  podCidrOverprovisionConfigs,

  /// The IP address range of the services IPs in this cluster. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) from the RFC-1918 private networks (e.g. 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16) to pick a specific range to use.
  required final pulumi.Input<String> servicesIpv4CidrBlock,

  /// The name of the existing secondary range in the cluster's subnetwork to use for service ClusterIPs. Alternatively, servicesIpv4CidrBlock can be used to automatically create a GKE-managed one.
  required final pulumi.Input<String> servicesSecondaryRangeName,

  /// The IP Stack type of the cluster. Choose between IPV4 and IPV4_IPV6. Default type is IPV4 Only if not set
  required final pulumi.Input<String> stackType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalIpRangesConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterIpAllocationPolicyAdditionalIpRangesConfig>,
            List<Map<String, dynamic>>
          >(
            additionalIpRangesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIpAllocationPolicyAdditionalIpRangesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalPodRangesConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterIpAllocationPolicyAdditionalPodRangesConfig>,
            List<Map<String, dynamic>>
          >(
            additionalPodRangesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIpAllocationPolicyAdditionalPodRangesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoIpamConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterIpAllocationPolicyAutoIpamConfig>,
            List<Map<String, dynamic>>
          >(
            autoIpamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIpAllocationPolicyAutoIpamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterIpv4CidrBlock': clusterIpv4CidrBlock,
      'clusterSecondaryRangeName': clusterSecondaryRangeName,
      'networkTierConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterIpAllocationPolicyNetworkTierConfig>,
            List<Map<String, dynamic>>
          >(
            networkTierConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIpAllocationPolicyNetworkTierConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podCidrOverprovisionConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterIpAllocationPolicyPodCidrOverprovisionConfig>,
            List<Map<String, dynamic>>
          >(
            podCidrOverprovisionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIpAllocationPolicyPodCidrOverprovisionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicesIpv4CidrBlock': servicesIpv4CidrBlock,
      'servicesSecondaryRangeName': servicesSecondaryRangeName,
      'stackType': stackType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalIpRangesConfigs: pulumi.decodeInput(
        map['additionalIpRangesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicyAdditionalIpRangesConfig.fromMap,
        ),
      ),
      additionalPodRangesConfigs: pulumi.decodeInput(
        map['additionalPodRangesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicyAdditionalPodRangesConfig.fromMap,
        ),
      ),
      autoIpamConfigs: pulumi.decodeInput(
        map['autoIpamConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicyAutoIpamConfig.fromMap,
        ),
      ),
      clusterIpv4CidrBlock: pulumi.decodeInput(
        map['clusterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      clusterSecondaryRangeName: pulumi.decodeInput(
        map['clusterSecondaryRangeName'],
        pulumi.decodeString,
      ),
      networkTierConfigs: pulumi.decodeInput(
        map['networkTierConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicyNetworkTierConfig.fromMap,
        ),
      ),
      podCidrOverprovisionConfigs: pulumi.decodeInput(
        map['podCidrOverprovisionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicyPodCidrOverprovisionConfig.fromMap,
        ),
      ),
      servicesIpv4CidrBlock: pulumi.decodeInput(
        map['servicesIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      servicesSecondaryRangeName: pulumi.decodeInput(
        map['servicesSecondaryRangeName'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeInput(map['stackType'], pulumi.decodeString),
    );
  }
}
