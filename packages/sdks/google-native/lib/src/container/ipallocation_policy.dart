// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipallocation_policy_ipv6_access_type.dart';
import 'ipallocation_policy_stack_type.dart';
import 'pod_cidroverprovision_config.dart';

/// Configuration for controlling how IPs are allocated in the cluster.
class const IPAllocationPolicy({
  /// This field is deprecated, use cluster_ipv4_cidr_block.
  final pulumi.Input<String?>? clusterIpv4Cidr,

  /// The IP address range for the cluster pod IPs. If this field is set, then `cluster.cluster_ipv4_cidr` must be left blank. This field is only applicable when `use_ip_aliases` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  final pulumi.Input<String?>? clusterIpv4CidrBlock,

  /// The name of the secondary range to be used for the cluster CIDR block. The secondary range will be used for pod IP addresses. This must be an existing secondary range associated with the cluster subnetwork. This field is only applicable with use_ip_aliases is true and create_subnetwork is false.
  final pulumi.Input<String?>? clusterSecondaryRangeName,

  /// Whether a new subnetwork will be created automatically for the cluster. This field is only applicable when `use_ip_aliases` is true.
  final pulumi.Input<bool?>? createSubnetwork,

  /// The ipv6 access type (internal or external) when create_subnetwork is true
  final pulumi.Input<IPAllocationPolicyIpv6AccessType?>? ipv6AccessType,

  /// This field is deprecated, use node_ipv4_cidr_block.
  final pulumi.Input<String?>? nodeIpv4Cidr,

  /// The IP address range of the instance IPs in this cluster. This is applicable only if `create_subnetwork` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  final pulumi.Input<String?>? nodeIpv4CidrBlock,

  /// [PRIVATE FIELD] Pod CIDR size overprovisioning config for the cluster. Pod CIDR size per node depends on max_pods_per_node. By default, the value of max_pods_per_node is doubled and then rounded off to next power of 2 to get the size of pod CIDR block per node. Example: max_pods_per_node of 30 would result in 64 IPs (/26). This config can disable the doubling of IPs (we still round off to next power of 2) Example: max_pods_per_node of 30 will result in 32 IPs (/27) when overprovisioning is disabled.
  final pulumi.Input<PodCIDROverprovisionConfig?>? podCidrOverprovisionConfig,

  /// This field is deprecated, use services_ipv4_cidr_block.
  final pulumi.Input<String?>? servicesIpv4Cidr,

  /// The IP address range of the services IPs in this cluster. If blank, a range will be automatically chosen with the default size. This field is only applicable when `use_ip_aliases` is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  final pulumi.Input<String?>? servicesIpv4CidrBlock,

  /// The name of the secondary range to be used as for the services CIDR block. The secondary range will be used for service ClusterIPs. This must be an existing secondary range associated with the cluster subnetwork. This field is only applicable with use_ip_aliases is true and create_subnetwork is false.
  final pulumi.Input<String?>? servicesSecondaryRangeName,

  /// The IP stack type of the cluster
  final pulumi.Input<IPAllocationPolicyStackType?>? stackType,

  /// A custom subnetwork name to be used if `create_subnetwork` is true. If this field is empty, then an automatic name will be chosen for the new subnetwork.
  final pulumi.Input<String?>? subnetworkName,

  /// The IP address range of the Cloud TPUs in this cluster. If unspecified, a range will be automatically chosen with the default size. This field is only applicable when `use_ip_aliases` is true. If unspecified, the range will use the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a specific netmask. Set to a [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) to pick a specific range to use.
  final pulumi.Input<String?>? tpuIpv4CidrBlock,

  /// Whether alias IPs will be used for pod IPs in the cluster. This is used in conjunction with use_routes. It cannot be true if use_routes is true. If both use_ip_aliases and use_routes are false, then the server picks the default IP allocation mode
  final pulumi.Input<bool?>? useIpAliases,

  /// Whether routes will be used for pod IPs in the cluster. This is used in conjunction with use_ip_aliases. It cannot be true if use_ip_aliases is true. If both use_ip_aliases and use_routes are false, then the server picks the default IP allocation mode
  final pulumi.Input<bool?>? useRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIpv4Cidr': ?clusterIpv4Cidr,
      'clusterIpv4CidrBlock': ?clusterIpv4CidrBlock,
      'clusterSecondaryRangeName': ?clusterSecondaryRangeName,
      'createSubnetwork': ?createSubnetwork,
      'ipv6AccessType':
          ?pulumi.Input.mapOptionalInputValue<
            IPAllocationPolicyIpv6AccessType,
            String
          >(ipv6AccessType, (value) => value.wireValue),
      'nodeIpv4Cidr': ?nodeIpv4Cidr,
      'nodeIpv4CidrBlock': ?nodeIpv4CidrBlock,
      'podCidrOverprovisionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PodCIDROverprovisionConfig,
            Map<String, dynamic>
          >(podCidrOverprovisionConfig, (value) => value.toMap()),
      'servicesIpv4Cidr': ?servicesIpv4Cidr,
      'servicesIpv4CidrBlock': ?servicesIpv4CidrBlock,
      'servicesSecondaryRangeName': ?servicesSecondaryRangeName,
      'stackType':
          ?pulumi.Input.mapOptionalInputValue<
            IPAllocationPolicyStackType,
            String
          >(stackType, (value) => value.wireValue),
      'subnetworkName': ?subnetworkName,
      'tpuIpv4CidrBlock': ?tpuIpv4CidrBlock,
      'useIpAliases': ?useIpAliases,
      'useRoutes': ?useRoutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIpv4Cidr: pulumi.decodeOptionalInput(
        map['clusterIpv4Cidr'],
        pulumi.decodeString,
      ),
      clusterIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['clusterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      clusterSecondaryRangeName: pulumi.decodeOptionalInput(
        map['clusterSecondaryRangeName'],
        pulumi.decodeString,
      ),
      createSubnetwork: pulumi.decodeOptionalInput(
        map['createSubnetwork'],
        pulumi.decodeBool,
      ),
      ipv6AccessType: pulumi.decodeEnumOptionalInput(
        map['ipv6AccessType'],
        IPAllocationPolicyIpv6AccessType.fromValue,
      ),
      nodeIpv4Cidr: pulumi.decodeOptionalInput(
        map['nodeIpv4Cidr'],
        pulumi.decodeString,
      ),
      nodeIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['nodeIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      podCidrOverprovisionConfig: pulumi.decodeOptionalObjectInput(
        map['podCidrOverprovisionConfig'],
        PodCIDROverprovisionConfig.fromMap,
      ),
      servicesIpv4Cidr: pulumi.decodeOptionalInput(
        map['servicesIpv4Cidr'],
        pulumi.decodeString,
      ),
      servicesIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['servicesIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      servicesSecondaryRangeName: pulumi.decodeOptionalInput(
        map['servicesSecondaryRangeName'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeEnumOptionalInput(
        map['stackType'],
        IPAllocationPolicyStackType.fromValue,
      ),
      subnetworkName: pulumi.decodeOptionalInput(
        map['subnetworkName'],
        pulumi.decodeString,
      ),
      tpuIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['tpuIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      useIpAliases: pulumi.decodeOptionalInput(
        map['useIpAliases'],
        pulumi.decodeBool,
      ),
      useRoutes: pulumi.decodeOptionalInput(
        map['useRoutes'],
        pulumi.decodeBool,
      ),
    );
  }
}
