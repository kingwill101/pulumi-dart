// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'virtual_network_peering_properties_format_databricks_virtual_network.dart';
import 'virtual_network_peering_properties_format_remote_virtual_network.dart';

/// {@template pulumi_databricks_vnet_peering_args_doc}
/// The set of arguments for VNetPeering.
/// {@endtemplate}
/// {@macro pulumi_databricks_vnet_peering_args_doc}
class const VNetPeeringArgs({
  /// Whether the forwarded traffic from the VMs in the local virtual network will be allowed/disallowed in remote virtual network.
  final pulumi.Input<bool?>? allowForwardedTraffic,

  /// If gateway links can be used in remote virtual networking to link to this virtual network.
  final pulumi.Input<bool?>? allowGatewayTransit,

  /// Whether the VMs in the local virtual network space would be able to access the VMs in remote virtual network space.
  final pulumi.Input<bool?>? allowVirtualNetworkAccess,

  /// The reference to the databricks virtual network address space.
  final pulumi.Input<AddressSpace?>? databricksAddressSpace,

  /// The remote virtual network should be in the same region. See here to learn more (https://docs.microsoft.com/en-us/azure/databricks/administration-guide/cloud-configurations/azure/vnet-peering).
  final pulumi.Input<
    VirtualNetworkPeeringPropertiesFormatDatabricksVirtualNetwork?
  >?
  databricksVirtualNetwork,

  /// The name of the workspace vNet peering.
  final pulumi.Input<String?>? peeringName,

  /// The reference to the remote virtual network address space.
  final pulumi.Input<AddressSpace?>? remoteAddressSpace,

  /// The remote virtual network should be in the same region. See here to learn more (https://docs.microsoft.com/en-us/azure/databricks/administration-guide/cloud-configurations/azure/vnet-peering).
  required final pulumi.Input<
    VirtualNetworkPeeringPropertiesFormatRemoteVirtualNetwork
  >
  remoteVirtualNetwork,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// If remote gateways can be used on this virtual network. If the flag is set to true, and allowGatewayTransit on remote peering is also true, virtual network will use gateways of remote virtual network for transit. Only one peering can have this flag set to true. This flag cannot be set if virtual network already has a gateway.
  final pulumi.Input<bool?>? useRemoteGateways,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'databricksAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(databricksAddressSpace, (value) => value.toMap()),
      'databricksVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPeeringPropertiesFormatDatabricksVirtualNetwork,
            Map<String, dynamic>
          >(databricksVirtualNetwork, (value) => value.toMap()),
      'peeringName': ?peeringName,
      'remoteAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(remoteAddressSpace, (value) => value.toMap()),
      'remoteVirtualNetwork':
          pulumi.Input.mapInputValue<
            VirtualNetworkPeeringPropertiesFormatRemoteVirtualNetwork,
            Map<String, dynamic>
          >(remoteVirtualNetwork, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'useRemoteGateways': ?useRemoteGateways,
      'workspaceName': workspaceName,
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
      databricksAddressSpace: pulumi.decodeOptionalObjectInput(
        map['databricksAddressSpace'],
        AddressSpace.fromMap,
      ),
      databricksVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['databricksVirtualNetwork'],
        VirtualNetworkPeeringPropertiesFormatDatabricksVirtualNetwork.fromMap,
      ),
      peeringName: pulumi.decodeOptionalInput(
        map['peeringName'],
        pulumi.decodeString,
      ),
      remoteAddressSpace: pulumi.decodeOptionalObjectInput(
        map['remoteAddressSpace'],
        AddressSpace.fromMap,
      ),
      remoteVirtualNetwork: pulumi.decodeObjectInput(
        map['remoteVirtualNetwork'],
        VirtualNetworkPeeringPropertiesFormatRemoteVirtualNetwork.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      useRemoteGateways: pulumi.decodeOptionalInput(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
