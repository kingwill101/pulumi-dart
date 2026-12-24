// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'sub_resource_response.dart';
import 'virtual_network_bgp_communities_response.dart';
import 'virtual_network_encryption_response.dart';

/// Peerings in a virtual network resource.
class const VirtualNetworkPeeringVirtualNetworkResponse({
  /// Whether the forwarded traffic from the VMs in the local virtual network will be allowed/disallowed in remote virtual network.
  final pulumi.Input<bool?>? allowForwardedTraffic,

  /// If gateway links can be used in remote virtual networking to link to this virtual network.
  final pulumi.Input<bool?>? allowGatewayTransit,

  /// Whether the VMs in the local virtual network space would be able to access the VMs in remote virtual network space.
  final pulumi.Input<bool?>? allowVirtualNetworkAccess,

  /// If we need to verify the provisioning state of the remote gateway.
  final pulumi.Input<bool?>? doNotVerifyRemoteGateways,

  /// Whether only Ipv6 address space is peered for subnet peering.
  final pulumi.Input<bool?>? enableOnlyIPv6Peering,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The local address space of the local virtual network that is peered.
  final pulumi.Input<AddressSpaceResponse?>? localAddressSpace,

  /// List of local subnet names that are subnet peered with remote virtual network.
  final pulumi.Input<List<String>?>? localSubnetNames,

  /// The current local address space of the local virtual network that is peered.
  final pulumi.Input<AddressSpaceResponse?>? localVirtualNetworkAddressSpace,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Whether complete virtual network address space is peered.
  final pulumi.Input<bool?>? peerCompleteVnets,

  /// The status of the virtual network peering.
  final pulumi.Input<String?>? peeringState,

  /// The peering sync status of the virtual network peering.
  final pulumi.Input<String?>? peeringSyncLevel,

  /// The provisioning state of the virtual network peering resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the address space peered with the remote virtual network.
  final pulumi.Input<AddressSpaceResponse?>? remoteAddressSpace,

  /// The reference to the remote virtual network's Bgp Communities.
  final pulumi.Input<VirtualNetworkBgpCommunitiesResponse?>?
  remoteBgpCommunities,

  /// List of remote subnet names from remote virtual network that are subnet peered.
  final pulumi.Input<List<String>?>? remoteSubnetNames,

  /// The reference to the remote virtual network. The remote virtual network can be in the same or different region (preview). See here to register for the preview and learn more (https://docs.microsoft.com/en-us/azure/virtual-network/virtual-network-create-peering).
  final pulumi.Input<SubResourceResponse?>? remoteVirtualNetwork,

  /// The reference to the current address space of the remote virtual network.
  final pulumi.Input<AddressSpaceResponse?>? remoteVirtualNetworkAddressSpace,

  /// The reference to the remote virtual network's encryption
  required final pulumi.Input<VirtualNetworkEncryptionResponse>
  remoteVirtualNetworkEncryption,

  /// The resourceGuid property of the Virtual Network peering resource.
  required final pulumi.Input<String> resourceGuid,

  /// Resource type.
  final pulumi.Input<String?>? type,

  /// If remote gateways can be used on this virtual network. If the flag is set to true, and allowGatewayTransit on remote peering is also true, virtual network will use gateways of remote virtual network for transit. Only one peering can have this flag set to true. This flag cannot be set if virtual network already has a gateway.
  final pulumi.Input<bool?>? useRemoteGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'doNotVerifyRemoteGateways': ?doNotVerifyRemoteGateways,
      'enableOnlyIPv6Peering': ?enableOnlyIPv6Peering,
      'etag': etag,
      'id': ?id,
      'localAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(localAddressSpace, (value) => value.toMap()),
      'localSubnetNames': ?localSubnetNames,
      'localVirtualNetworkAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(localVirtualNetworkAddressSpace, (value) => value.toMap()),
      'name': ?name,
      'peerCompleteVnets': ?peerCompleteVnets,
      'peeringState': ?peeringState,
      'peeringSyncLevel': ?peeringSyncLevel,
      'provisioningState': provisioningState,
      'remoteAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(remoteAddressSpace, (value) => value.toMap()),
      'remoteBgpCommunities':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkBgpCommunitiesResponse,
            Map<String, dynamic>
          >(remoteBgpCommunities, (value) => value.toMap()),
      'remoteSubnetNames': ?remoteSubnetNames,
      'remoteVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(remoteVirtualNetwork, (value) => value.toMap()),
      'remoteVirtualNetworkAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(remoteVirtualNetworkAddressSpace, (value) => value.toMap()),
      'remoteVirtualNetworkEncryption':
          pulumi.Input.mapInputValue<
            VirtualNetworkEncryptionResponse,
            Map<String, dynamic>
          >(remoteVirtualNetworkEncryption, (value) => value.toMap()),
      'resourceGuid': resourceGuid,
      'type': ?type,
      'useRemoteGateways': ?useRemoteGateways,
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
      doNotVerifyRemoteGateways: pulumi.decodeOptionalInput(
        map['doNotVerifyRemoteGateways'],
        pulumi.decodeBool,
      ),
      enableOnlyIPv6Peering: pulumi.decodeOptionalInput(
        map['enableOnlyIPv6Peering'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      localAddressSpace: pulumi.decodeOptionalObjectInput(
        map['localAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      localSubnetNames: pulumi.decodeOptionalInput(
        map['localSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localVirtualNetworkAddressSpace: pulumi.decodeOptionalObjectInput(
        map['localVirtualNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerCompleteVnets: pulumi.decodeOptionalInput(
        map['peerCompleteVnets'],
        pulumi.decodeBool,
      ),
      peeringState: pulumi.decodeOptionalInput(
        map['peeringState'],
        pulumi.decodeString,
      ),
      peeringSyncLevel: pulumi.decodeOptionalInput(
        map['peeringSyncLevel'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteAddressSpace: pulumi.decodeOptionalObjectInput(
        map['remoteAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      remoteBgpCommunities: pulumi.decodeOptionalObjectInput(
        map['remoteBgpCommunities'],
        VirtualNetworkBgpCommunitiesResponse.fromMap,
      ),
      remoteSubnetNames: pulumi.decodeOptionalInput(
        map['remoteSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['remoteVirtualNetwork'],
        SubResourceResponse.fromMap,
      ),
      remoteVirtualNetworkAddressSpace: pulumi.decodeOptionalObjectInput(
        map['remoteVirtualNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      remoteVirtualNetworkEncryption: pulumi.decodeObjectInput(
        map['remoteVirtualNetworkEncryption'],
        VirtualNetworkEncryptionResponse.fromMap,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      useRemoteGateways: pulumi.decodeOptionalInput(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
    );
  }
}
