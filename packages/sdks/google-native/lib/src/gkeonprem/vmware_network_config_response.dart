// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_control_plane_v2_config_response.dart';
import 'vmware_dhcp_ip_config_response.dart';
import 'vmware_host_config_response.dart';
import 'vmware_static_ip_config_response.dart';

/// Specifies network config for the VMware user cluster.
class const VmwareNetworkConfigResponse({
  /// Configuration for control plane V2 mode.
  required final pulumi.Input<VmwareControlPlaneV2ConfigResponse>
  controlPlaneV2Config,

  /// Configuration settings for a DHCP IP configuration.
  required final pulumi.Input<VmwareDhcpIpConfigResponse> dhcpIpConfig,

  /// Represents common network settings irrespective of the host's IP address.
  required final pulumi.Input<VmwareHostConfigResponse> hostConfig,

  /// All pods in the cluster are assigned an RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> podAddressCidrBlocks,

  /// All services in the cluster are assigned an RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> serviceAddressCidrBlocks,

  /// Configuration settings for a static IP configuration.
  required final pulumi.Input<VmwareStaticIpConfigResponse> staticIpConfig,

  /// vcenter_network specifies vCenter network name. Inherited from the admin cluster.
  required final pulumi.Input<String> vcenterNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneV2Config':
          pulumi.Input.mapInputValue<
            VmwareControlPlaneV2ConfigResponse,
            Map<String, dynamic>
          >(controlPlaneV2Config, (value) => value.toMap()),
      'dhcpIpConfig':
          pulumi.Input.mapInputValue<
            VmwareDhcpIpConfigResponse,
            Map<String, dynamic>
          >(dhcpIpConfig, (value) => value.toMap()),
      'hostConfig':
          pulumi.Input.mapInputValue<
            VmwareHostConfigResponse,
            Map<String, dynamic>
          >(hostConfig, (value) => value.toMap()),
      'podAddressCidrBlocks': podAddressCidrBlocks,
      'serviceAddressCidrBlocks': serviceAddressCidrBlocks,
      'staticIpConfig':
          pulumi.Input.mapInputValue<
            VmwareStaticIpConfigResponse,
            Map<String, dynamic>
          >(staticIpConfig, (value) => value.toMap()),
      'vcenterNetwork': vcenterNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneV2Config: pulumi.decodeObjectInput(
        map['controlPlaneV2Config'],
        VmwareControlPlaneV2ConfigResponse.fromMap,
      ),
      dhcpIpConfig: pulumi.decodeObjectInput(
        map['dhcpIpConfig'],
        VmwareDhcpIpConfigResponse.fromMap,
      ),
      hostConfig: pulumi.decodeObjectInput(
        map['hostConfig'],
        VmwareHostConfigResponse.fromMap,
      ),
      podAddressCidrBlocks: pulumi.decodeInput(
        map['podAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAddressCidrBlocks: pulumi.decodeInput(
        map['serviceAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      staticIpConfig: pulumi.decodeObjectInput(
        map['staticIpConfig'],
        VmwareStaticIpConfigResponse.fromMap,
      ),
      vcenterNetwork: pulumi.decodeInput(
        map['vcenterNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
