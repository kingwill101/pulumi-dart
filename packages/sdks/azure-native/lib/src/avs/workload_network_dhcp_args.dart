// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_dhcp_args_doc}
/// The set of arguments for WorkloadNetworkDhcp.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_dhcp_args_doc}
class const WorkloadNetworkDhcpArgs({
  /// The ID of the DHCP configuration
  final pulumi.Input<String?>? dhcpId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpId': ?dhcpId,
      'privateCloudName': privateCloudName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpId: pulumi.decodeOptionalInput(map['dhcpId'], pulumi.decodeString),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
