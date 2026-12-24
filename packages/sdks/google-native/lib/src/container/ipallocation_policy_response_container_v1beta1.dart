// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_pod_ranges_config_response_container_v1beta1.dart';
import 'pod_cidroverprovision_config_response_container_v1beta1.dart';

/// Configuration for controlling how IPs are allocated in the cluster.
class const IPAllocationPolicyResponseContainerV1beta1({
  /// [Output only] The additional pod ranges that are added to the cluster. These pod ranges can be used by new node pools to allocate pod IPs automatically. Once the range is removed it will not show up in IPAllocationPolicy.
  required final pulumi.Input<AdditionalPodRangesConfigResponseContainerV1beta1>
  additionalPodRangesConfig,

  /// If true, allow allocation of cluster CIDR ranges that overlap with certain kinds of network routes. By default we do not allow cluster CIDR ranges to intersect with any user declared routes. With allow_route_overlap == true, we allow overlapping with CIDR ranges that are larger than the cluster CIDR range. If this field is set to true, then cluster and services CIDRs must be fully-specified (e.g. `10.96.0.0/14`, but not `/14`), which means: 1) When `use_ip_aliases` is true, `cluster_ipv4_cidr_block` and `services_ipv4_cidr_block` must be fully-specified. 2) When `use_ip_aliases` is false, `cluster.cluster_ipv4_cidr` muse be fully-specified.
  required final pulumi.Input<bool> allowRouteOverlap,

  /// This field is deprecated, use cluster_ipv4_cidr_block.
  required final pulumi.Input<String> clusterIpv4Cidr,

  /// The IP address range for the cluster pod IPs. If this field is set, then `cluster.cluster_ipv4_cidr` must be left blank. This field is only applicable when `use_ip_aliases` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  required final pulumi.Input<String> clusterIpv4CidrBlock,

  /// The name of the secondary range to be used for the cluster CIDR block. The secondary range will be used for pod IP addresses. This must be an existing secondary range associated with the cluster subnetwork. This field is only applicable with use_ip_aliases and create_subnetwork is false.
  required final pulumi.Input<String> clusterSecondaryRangeName,

  /// Whether a new subnetwork will be created automatically for the cluster. This field is only applicable when `use_ip_aliases` is true.
  required final pulumi.Input<bool> createSubnetwork,

  /// [Output only] The utilization of the cluster default IPv4 range for the pod. The ratio is Usage/[Total number of IPs in the secondary range], Usage=numNodes*numZones*podIPsPerNode.
  required final pulumi.Input<double> defaultPodIpv4RangeUtilization,

  /// The ipv6 access type (internal or external) when create_subnetwork is true
  required final pulumi.Input<String> ipv6AccessType,

  /// This field is deprecated, use node_ipv4_cidr_block.
  required final pulumi.Input<String> nodeIpv4Cidr,

  /// The IP address range of the instance IPs in this cluster. This is applicable only if `create_subnetwork` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  required final pulumi.Input<String> nodeIpv4CidrBlock,

  /// [PRIVATE FIELD] Pod CIDR size overprovisioning config for the cluster. Pod CIDR size per node depends on max_pods_per_node. By default, the value of max_pods_per_node is doubled and then rounded off to next power of 2 to get the size of pod CIDR block per node. Example: max_pods_per_node of 30 would result in 64 IPs (/26). This config can disable the doubling of IPs (we still round off to next power of 2) Example: max_pods_per_node of 30 will result in 32 IPs (/27) when overprovisioning is disabled.
  required final pulumi.Input<
    PodCIDROverprovisionConfigResponseContainerV1beta1
  >
  podCidrOverprovisionConfig,

  /// This field is deprecated, use services_ipv4_cidr_block.
  required final pulumi.Input<String> servicesIpv4Cidr,

  /// The IP address range of the services IPs in this cluster. If blank, a range will be automatically chosen with the default size. This field is only applicable when `use_ip_aliases` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  required final pulumi.Input<String> servicesIpv4CidrBlock,

  /// [Output only] The services IPv6 CIDR block for the cluster.
  required final pulumi.Input<String> servicesIpv6CidrBlock,

  /// The name of the secondary range to be used as for the services CIDR block. The secondary range will be used for service ClusterIPs. This must be an existing secondary range associated with the cluster subnetwork. This field is only applicable with use_ip_aliases and create_subnetwork is false.
  required final pulumi.Input<String> servicesSecondaryRangeName,

  /// IP stack type
  required final pulumi.Input<String> stackType,

  /// [Output only] The subnet's IPv6 CIDR block used by nodes and pods.
  required final pulumi.Input<String> subnetIpv6CidrBlock,

  /// A custom subnetwork name to be used if `create_subnetwork` is true. If this field is empty, then an automatic name will be chosen for the new subnetwork.
  required final pulumi.Input<String> subnetworkName,

  /// The IP address range of the Cloud TPUs in this cluster. If unspecified, a range will be automatically chosen with the default size. This field is only applicable when `use_ip_aliases` is true. If unspecified, the range will use the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use. This field is deprecated, use cluster.tpu_config.ipv4_cidr_block instead.
  required final pulumi.Input<String> tpuIpv4CidrBlock,

  /// Whether alias IPs will be used for pod IPs in the cluster. This is used in conjunction with use_routes. It cannot be true if use_routes is true. If both use_ip_aliases and use_routes are false, then the server picks the default IP allocation mode
  required final pulumi.Input<bool> useIpAliases,

  /// Whether routes will be used for pod IPs in the cluster. This is used in conjunction with use_ip_aliases. It cannot be true if use_ip_aliases is true. If both use_ip_aliases and use_routes are false, then the server picks the default IP allocation mode
  required final pulumi.Input<bool> useRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPodRangesConfig':
          pulumi.Input.mapInputValue<
            AdditionalPodRangesConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(additionalPodRangesConfig, (value) => value.toMap()),
      'allowRouteOverlap': allowRouteOverlap,
      'clusterIpv4Cidr': clusterIpv4Cidr,
      'clusterIpv4CidrBlock': clusterIpv4CidrBlock,
      'clusterSecondaryRangeName': clusterSecondaryRangeName,
      'createSubnetwork': createSubnetwork,
      'defaultPodIpv4RangeUtilization': defaultPodIpv4RangeUtilization,
      'ipv6AccessType': ipv6AccessType,
      'nodeIpv4Cidr': nodeIpv4Cidr,
      'nodeIpv4CidrBlock': nodeIpv4CidrBlock,
      'podCidrOverprovisionConfig':
          pulumi.Input.mapInputValue<
            PodCIDROverprovisionConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(podCidrOverprovisionConfig, (value) => value.toMap()),
      'servicesIpv4Cidr': servicesIpv4Cidr,
      'servicesIpv4CidrBlock': servicesIpv4CidrBlock,
      'servicesIpv6CidrBlock': servicesIpv6CidrBlock,
      'servicesSecondaryRangeName': servicesSecondaryRangeName,
      'stackType': stackType,
      'subnetIpv6CidrBlock': subnetIpv6CidrBlock,
      'subnetworkName': subnetworkName,
      'tpuIpv4CidrBlock': tpuIpv4CidrBlock,
      'useIpAliases': useIpAliases,
      'useRoutes': useRoutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPodRangesConfig: pulumi.decodeObjectInput(
        map['additionalPodRangesConfig'],
        AdditionalPodRangesConfigResponseContainerV1beta1.fromMap,
      ),
      allowRouteOverlap: pulumi.decodeInput(
        map['allowRouteOverlap'],
        pulumi.decodeBool,
      ),
      clusterIpv4Cidr: pulumi.decodeInput(
        map['clusterIpv4Cidr'],
        pulumi.decodeString,
      ),
      clusterIpv4CidrBlock: pulumi.decodeInput(
        map['clusterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      clusterSecondaryRangeName: pulumi.decodeInput(
        map['clusterSecondaryRangeName'],
        pulumi.decodeString,
      ),
      createSubnetwork: pulumi.decodeInput(
        map['createSubnetwork'],
        pulumi.decodeBool,
      ),
      defaultPodIpv4RangeUtilization: pulumi.decodeInput(
        map['defaultPodIpv4RangeUtilization'],
        pulumi.decodeNumber,
      ),
      ipv6AccessType: pulumi.decodeInput(
        map['ipv6AccessType'],
        pulumi.decodeString,
      ),
      nodeIpv4Cidr: pulumi.decodeInput(
        map['nodeIpv4Cidr'],
        pulumi.decodeString,
      ),
      nodeIpv4CidrBlock: pulumi.decodeInput(
        map['nodeIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      podCidrOverprovisionConfig: pulumi.decodeObjectInput(
        map['podCidrOverprovisionConfig'],
        PodCIDROverprovisionConfigResponseContainerV1beta1.fromMap,
      ),
      servicesIpv4Cidr: pulumi.decodeInput(
        map['servicesIpv4Cidr'],
        pulumi.decodeString,
      ),
      servicesIpv4CidrBlock: pulumi.decodeInput(
        map['servicesIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      servicesIpv6CidrBlock: pulumi.decodeInput(
        map['servicesIpv6CidrBlock'],
        pulumi.decodeString,
      ),
      servicesSecondaryRangeName: pulumi.decodeInput(
        map['servicesSecondaryRangeName'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeInput(map['stackType'], pulumi.decodeString),
      subnetIpv6CidrBlock: pulumi.decodeInput(
        map['subnetIpv6CidrBlock'],
        pulumi.decodeString,
      ),
      subnetworkName: pulumi.decodeInput(
        map['subnetworkName'],
        pulumi.decodeString,
      ),
      tpuIpv4CidrBlock: pulumi.decodeInput(
        map['tpuIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      useIpAliases: pulumi.decodeInput(map['useIpAliases'], pulumi.decodeBool),
      useRoutes: pulumi.decodeInput(map['useRoutes'], pulumi.decodeBool),
    );
  }
}
