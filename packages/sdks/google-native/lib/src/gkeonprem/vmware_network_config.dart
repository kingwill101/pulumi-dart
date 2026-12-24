// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_control_plane_v2_config.dart';
import 'vmware_dhcp_ip_config.dart';
import 'vmware_host_config.dart';
import 'vmware_static_ip_config.dart';

/// Specifies network config for the VMware user cluster.
class const VmwareNetworkConfig({
  /// Configuration for control plane V2 mode.
  final pulumi.Input<VmwareControlPlaneV2Config?>? controlPlaneV2Config,

  /// Configuration settings for a DHCP IP configuration.
  final pulumi.Input<VmwareDhcpIpConfig?>? dhcpIpConfig,

  /// Represents common network settings irrespective of the host's IP address.
  final pulumi.Input<VmwareHostConfig?>? hostConfig,

  /// All pods in the cluster are assigned an RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> podAddressCidrBlocks,

  /// All services in the cluster are assigned an RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> serviceAddressCidrBlocks,

  /// Configuration settings for a static IP configuration.
  final pulumi.Input<VmwareStaticIpConfig?>? staticIpConfig,

  /// vcenter_network specifies vCenter network name. Inherited from the admin cluster.
  final pulumi.Input<String?>? vcenterNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneV2Config':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareControlPlaneV2Config,
            Map<String, dynamic>
          >(controlPlaneV2Config, (value) => value.toMap()),
      'dhcpIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareDhcpIpConfig,
            Map<String, dynamic>
          >(dhcpIpConfig, (value) => value.toMap()),
      'hostConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareHostConfig,
            Map<String, dynamic>
          >(hostConfig, (value) => value.toMap()),
      'podAddressCidrBlocks': podAddressCidrBlocks,
      'serviceAddressCidrBlocks': serviceAddressCidrBlocks,
      'staticIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareStaticIpConfig,
            Map<String, dynamic>
          >(staticIpConfig, (value) => value.toMap()),
      'vcenterNetwork': ?vcenterNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneV2Config: pulumi.decodeOptionalObjectInput(
        map['controlPlaneV2Config'],
        VmwareControlPlaneV2Config.fromMap,
      ),
      dhcpIpConfig: pulumi.decodeOptionalObjectInput(
        map['dhcpIpConfig'],
        VmwareDhcpIpConfig.fromMap,
      ),
      hostConfig: pulumi.decodeOptionalObjectInput(
        map['hostConfig'],
        VmwareHostConfig.fromMap,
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
        VmwareStaticIpConfig.fromMap,
      ),
      vcenterNetwork: pulumi.decodeOptionalInput(
        map['vcenterNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
