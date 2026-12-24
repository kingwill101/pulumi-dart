// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'sub_resource_response.dart';
import 'virtual_network_bgp_communities_response.dart';
import 'virtual_network_encryption_response.dart';

/// Result data returned by getVirtualNetworkPeering.
class const GetVirtualNetworkPeeringResult({
  /// Whether the forwarded traffic from the VMs in the local virtual network will be allowed/disallowed in remote virtual network.
  final bool? allowForwardedTraffic,

  /// If gateway links can be used in remote virtual networking to link to this virtual network.
  final bool? allowGatewayTransit,

  /// Whether the VMs in the local virtual network space would be able to access the VMs in remote virtual network space.
  final bool? allowVirtualNetworkAccess,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// If we need to verify the provisioning state of the remote gateway.
  final bool? doNotVerifyRemoteGateways,

  /// Whether only Ipv6 address space is peered for subnet peering.
  final bool? enableOnlyIPv6Peering,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The local address space of the local virtual network that is peered.
  final AddressSpaceResponse? localAddressSpace,

  /// List of local subnet names that are subnet peered with remote virtual network.
  final List<String>? localSubnetNames,

  /// The current local address space of the local virtual network that is peered.
  final AddressSpaceResponse? localVirtualNetworkAddressSpace,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Whether complete virtual network address space is peered.
  final bool? peerCompleteVnets,

  /// The status of the virtual network peering.
  final String? peeringState,

  /// The peering sync status of the virtual network peering.
  final String? peeringSyncLevel,

  /// The provisioning state of the virtual network peering resource.
  final String? provisioningState,

  /// The reference to the address space peered with the remote virtual network.
  final AddressSpaceResponse? remoteAddressSpace,

  /// The reference to the remote virtual network's Bgp Communities.
  final VirtualNetworkBgpCommunitiesResponse? remoteBgpCommunities,

  /// List of remote subnet names from remote virtual network that are subnet peered.
  final List<String>? remoteSubnetNames,

  /// The reference to the remote virtual network. The remote virtual network can be in the same or different region (preview). See here to register for the preview and learn more (https://docs.microsoft.com/en-us/azure/virtual-network/virtual-network-create-peering).
  final SubResourceResponse? remoteVirtualNetwork,

  /// The reference to the current address space of the remote virtual network.
  final AddressSpaceResponse? remoteVirtualNetworkAddressSpace,

  /// The reference to the remote virtual network's encryption
  final VirtualNetworkEncryptionResponse? remoteVirtualNetworkEncryption,

  /// The resourceGuid property of the Virtual Network peering resource.
  final String? resourceGuid,

  /// Resource type.
  final String? type,

  /// If remote gateways can be used on this virtual network. If the flag is set to true, and allowGatewayTransit on remote peering is also true, virtual network will use gateways of remote virtual network for transit. Only one peering can have this flag set to true. This flag cannot be set if virtual network already has a gateway.
  final bool? useRemoteGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'azureApiVersion': ?azureApiVersion,
      'doNotVerifyRemoteGateways': ?doNotVerifyRemoteGateways,
      'enableOnlyIPv6Peering': ?enableOnlyIPv6Peering,
      'etag': ?etag,
      'id': ?id,
      'localAddressSpace': ?localAddressSpace?.toMap(),
      'localSubnetNames': ?localSubnetNames,
      'localVirtualNetworkAddressSpace': ?localVirtualNetworkAddressSpace
          ?.toMap(),
      'name': ?name,
      'peerCompleteVnets': ?peerCompleteVnets,
      'peeringState': ?peeringState,
      'peeringSyncLevel': ?peeringSyncLevel,
      'provisioningState': ?provisioningState,
      'remoteAddressSpace': ?remoteAddressSpace?.toMap(),
      'remoteBgpCommunities': ?remoteBgpCommunities?.toMap(),
      'remoteSubnetNames': ?remoteSubnetNames,
      'remoteVirtualNetwork': ?remoteVirtualNetwork?.toMap(),
      'remoteVirtualNetworkAddressSpace': ?remoteVirtualNetworkAddressSpace
          ?.toMap(),
      'remoteVirtualNetworkEncryption': ?remoteVirtualNetworkEncryption
          ?.toMap(),
      'resourceGuid': ?resourceGuid,
      'type': ?type,
      'useRemoteGateways': ?useRemoteGateways,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowForwardedTraffic: pulumi.decodeOptional(
        map['allowForwardedTraffic'],
        pulumi.decodeBool,
      ),
      allowGatewayTransit: pulumi.decodeOptional(
        map['allowGatewayTransit'],
        pulumi.decodeBool,
      ),
      allowVirtualNetworkAccess: pulumi.decodeOptional(
        map['allowVirtualNetworkAccess'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      doNotVerifyRemoteGateways: pulumi.decodeOptional(
        map['doNotVerifyRemoteGateways'],
        pulumi.decodeBool,
      ),
      enableOnlyIPv6Peering: pulumi.decodeOptional(
        map['enableOnlyIPv6Peering'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAddressSpace: pulumi.decodeNullableObject(
        map['localAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      localSubnetNames: pulumi.decodeOptional(
        map['localSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localVirtualNetworkAddressSpace: pulumi.decodeNullableObject(
        map['localVirtualNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerCompleteVnets: pulumi.decodeOptional(
        map['peerCompleteVnets'],
        pulumi.decodeBool,
      ),
      peeringState: pulumi.decodeOptional(
        map['peeringState'],
        pulumi.decodeString,
      ),
      peeringSyncLevel: pulumi.decodeOptional(
        map['peeringSyncLevel'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteAddressSpace: pulumi.decodeNullableObject(
        map['remoteAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      remoteBgpCommunities: pulumi.decodeNullableObject(
        map['remoteBgpCommunities'],
        VirtualNetworkBgpCommunitiesResponse.fromMap,
      ),
      remoteSubnetNames: pulumi.decodeOptional(
        map['remoteSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteVirtualNetwork: pulumi.decodeNullableObject(
        map['remoteVirtualNetwork'],
        SubResourceResponse.fromMap,
      ),
      remoteVirtualNetworkAddressSpace: pulumi.decodeNullableObject(
        map['remoteVirtualNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      remoteVirtualNetworkEncryption: pulumi.decodeNullableObject(
        map['remoteVirtualNetworkEncryption'],
        VirtualNetworkEncryptionResponse.fromMap,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useRemoteGateways: pulumi.decodeOptional(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
    );
  }
}
