// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_dhcp_args_doc}
/// Arguments for getWorkloadNetworkDhcp.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_dhcp_args_doc}
class const GetWorkloadNetworkDhcpArgs({
  /// The ID of the DHCP configuration
  required final pulumi.Input<String> dhcpId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpId': dhcpId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpId: pulumi.decodeInput(map['dhcpId'], pulumi.decodeString),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
