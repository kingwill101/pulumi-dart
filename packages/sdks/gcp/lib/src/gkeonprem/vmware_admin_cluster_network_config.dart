// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_network_config_dhcp_ip_config.dart';
import 'vmware_admin_cluster_network_config_ha_control_plane_config.dart';
import 'vmware_admin_cluster_network_config_host_config.dart';
import 'vmware_admin_cluster_network_config_static_ip_config.dart';

class const VmwareAdminClusterNetworkConfig({
  /// Configuration settings for a DHCP IP configuration.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterNetworkConfigDhcpIpConfig?>?
  dhcpIpConfig,

  /// Configuration for HA admin cluster control plane.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterNetworkConfigHaControlPlaneConfig?>?
  haControlPlaneConfig,

  /// Represents common network settings irrespective of the host's IP address.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterNetworkConfigHostConfig?>? hostConfig,

  /// All pods in the cluster are assigned an RFC1918 IPv4 address from these ranges.
  /// Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> podAddressCidrBlocks,

  /// All services in the cluster are assigned an RFC1918 IPv4 address
  /// from these ranges. Only a single range is supported.. This field
  /// cannot be changed after creation.
  required final pulumi.Input<List<String>> serviceAddressCidrBlocks,

  /// Configuration settings for a static IP configuration.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterNetworkConfigStaticIpConfig?>?
  staticIpConfig,

  /// vcenter_network specifies vCenter network name.
  final pulumi.Input<String?>? vcenterNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterNetworkConfigDhcpIpConfig,
            Map<String, dynamic>
          >(dhcpIpConfig, (value) => value.toMap()),
      'haControlPlaneConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterNetworkConfigHaControlPlaneConfig,
            Map<String, dynamic>
          >(haControlPlaneConfig, (value) => value.toMap()),
      'hostConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterNetworkConfigHostConfig,
            Map<String, dynamic>
          >(hostConfig, (value) => value.toMap()),
      'podAddressCidrBlocks': podAddressCidrBlocks,
      'serviceAddressCidrBlocks': serviceAddressCidrBlocks,
      'staticIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterNetworkConfigStaticIpConfig,
            Map<String, dynamic>
          >(staticIpConfig, (value) => value.toMap()),
      'vcenterNetwork': ?vcenterNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpIpConfig: pulumi.decodeOptionalObjectInput(
        map['dhcpIpConfig'],
        VmwareAdminClusterNetworkConfigDhcpIpConfig.fromMap,
      ),
      haControlPlaneConfig: pulumi.decodeOptionalObjectInput(
        map['haControlPlaneConfig'],
        VmwareAdminClusterNetworkConfigHaControlPlaneConfig.fromMap,
      ),
      hostConfig: pulumi.decodeOptionalObjectInput(
        map['hostConfig'],
        VmwareAdminClusterNetworkConfigHostConfig.fromMap,
      ),
      podAddressCidrBlocks: pulumi.decodeInput(
        map['podAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAddressCidrBlocks: pulumi.decodeInput(
        map['serviceAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      staticIpConfig: pulumi.decodeOptionalObjectInput(
        map['staticIpConfig'],
        VmwareAdminClusterNetworkConfigStaticIpConfig.fromMap,
      ),
      vcenterNetwork: pulumi.decodeOptionalInput(
        map['vcenterNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
