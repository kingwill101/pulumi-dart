// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databricks_virtual_network_peering_virtual_network_peering_args_doc}
/// The set of arguments for VirtualNetworkPeering.
/// {@endtemplate}
/// {@macro pulumi_databricks_virtual_network_peering_virtual_network_peering_args_doc}
class const VirtualNetworkPeeringArgs({
  /// Can the forwarded traffic from the VMs in the local virtual network be forwarded to the remote virtual network? Defaults to `false`.
  final pulumi.Input<bool?>? allowForwardedTraffic,

  /// Can the gateway links be used in the remote virtual network to link to the Databricks virtual network? Defaults to `false`.
  final pulumi.Input<bool?>? allowGatewayTransit,

  /// Can the VMs in the local virtual network space access the VMs in the remote virtual network space? Defaults to `true`.
  final pulumi.Input<bool?>? allowVirtualNetworkAccess,

  /// Specifies the name of the Databricks Virtual Network Peering resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of address blocks reserved for the remote virtual network in CIDR notation. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> remoteAddressSpacePrefixes,

  /// The ID of the remote virtual network. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The remote virtual network should be in the same region as the databricks workspace. Please see the [product documentation](https://learn.microsoft.com/azure/databricks/administration-guide/cloud-configurations/azure/vnet-peering) for more information.
  required final pulumi.Input<String> remoteVirtualNetworkId,

  /// The name of the Resource Group in which the Databricks Virtual Network Peering should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Can remote gateways be used on the Databricks virtual network? Defaults to `false`.
  ///
  /// &gt; **Note:** If the `useRemoteGateways` is set to `true`, and `allowGatewayTransit` on the remote peering is also `true`, the virtual network will use the gateways of the remote virtual network for transit. Only one peering can have this flag set to `true`. `useRemoteGateways` cannot be set if the virtual network already has a gateway.
  final pulumi.Input<bool?>? useRemoteGateways,

  /// The ID of the Databricks Workspace that this Databricks Virtual Network Peering is bound. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'name': ?name,
      'remoteAddressSpacePrefixes': remoteAddressSpacePrefixes,
      'remoteVirtualNetworkId': remoteVirtualNetworkId,
      'resourceGroupName': resourceGroupName,
      'useRemoteGateways': ?useRemoteGateways,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowForwardedTraffic: pulumi.decodeOptionalInput(
        map['allowForwardedTraffic'],
        pulumi.decodeBool,
      ),
      allowGatewayTransit: pulumi.decodeOptionalInput(
        map['allowGatewayTransit'],
        pulumi.decodeBool,
      ),
      allowVirtualNetworkAccess: pulumi.decodeOptionalInput(
        map['allowVirtualNetworkAccess'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteAddressSpacePrefixes: pulumi.decodeInput(
        map['remoteAddressSpacePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteVirtualNetworkId: pulumi.decodeInput(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      useRemoteGateways: pulumi.decodeOptionalInput(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
