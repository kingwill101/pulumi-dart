// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'dhcp_options_response.dart';
import 'extended_location_response.dart';
import 'flow_log_response.dart';
import 'sub_resource_response.dart';
import 'subnet_response.dart';
import 'virtual_network_bgp_communities_response.dart';
import 'virtual_network_encryption_response.dart';
import 'virtual_network_peering_virtual_network_response.dart';

/// Result data returned by getVirtualNetwork.
class GetVirtualNetworkResult {
  /// The AddressSpace that contains an array of IP address ranges that can be used by subnets.
  final AddressSpaceResponse? addressSpace;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
  final VirtualNetworkBgpCommunitiesResponse? bgpCommunities;

  /// The DDoS protection plan associated with the virtual network.
  final SubResourceResponse? ddosProtectionPlan;

  /// The dhcpOptions that contains an array of DNS servers available to VMs deployed in the virtual network.
  final DhcpOptionsResponse? dhcpOptions;

  /// Indicates if DDoS protection is enabled for all the protected resources in the virtual network. It requires a DDoS protection plan associated with the resource.
  final bool? enableDdosProtection;

  /// Indicates if VM protection is enabled for all the subnets in the virtual network.
  final bool? enableVmProtection;

  /// Indicates if encryption is enabled on virtual network and if VM without encryption is allowed in encrypted VNet.
  final VirtualNetworkEncryptionResponse? encryption;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// The extended location of the virtual network.
  final ExtendedLocationResponse? extendedLocation;

  /// A collection of references to flow log resources.
  final List<FlowLogResponse>? flowLogs;

  /// The FlowTimeout value (in minutes) for the Virtual Network
  final int? flowTimeoutInMinutes;

  /// Resource ID.
  final String? id;

  /// Array of IpAllocation which reference this VNET.
  final List<SubResourceResponse>? ipAllocations;

  /// Resource location.
  final String? location;

  /// Resource name.
  final String? name;

  /// Private Endpoint VNet Policies.
  final String? privateEndpointVNetPolicies;

  /// The provisioning state of the virtual network resource.
  final String? provisioningState;

  /// The resourceGuid property of the Virtual Network resource.
  final String? resourceGuid;

  /// A list of subnets in a Virtual Network.
  final List<SubnetResponse>? subnets;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Resource type.
  final String? type;

  /// A list of peerings in a Virtual Network.
  final List<VirtualNetworkPeeringVirtualNetworkResponse>?
  virtualNetworkPeerings;

  /// Creates a new [GetVirtualNetworkResult].
  /// [addressSpace] The AddressSpace that contains an array of IP address ranges that can be used by subnets.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [bgpCommunities] Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
  /// [ddosProtectionPlan] The DDoS protection plan associated with the virtual network.
  /// [dhcpOptions] The dhcpOptions that contains an array of DNS servers available to VMs deployed in the virtual network.
  /// [enableDdosProtection] Indicates if DDoS protection is enabled for all the protected resources in the virtual network. It requires a DDoS protection plan associated with the resource.
  /// [enableVmProtection] Indicates if VM protection is enabled for all the subnets in the virtual network.
  /// [encryption] Indicates if encryption is enabled on virtual network and if VM without encryption is allowed in encrypted VNet.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [extendedLocation] The extended location of the virtual network.
  /// [flowLogs] A collection of references to flow log resources.
  /// [flowTimeoutInMinutes] The FlowTimeout value (in minutes) for the Virtual Network
  /// [id] Resource ID.
  /// [ipAllocations] Array of IpAllocation which reference this VNET.
  /// [location] Resource location.
  /// [name] Resource name.
  /// [privateEndpointVNetPolicies] Private Endpoint VNet Policies.
  /// [provisioningState] The provisioning state of the virtual network resource.
  /// [resourceGuid] The resourceGuid property of the Virtual Network resource.
  /// [subnets] A list of subnets in a Virtual Network.
  /// [tags] Resource tags.
  /// [type] Resource type.
  /// [virtualNetworkPeerings] A list of peerings in a Virtual Network.
  new({
    this.addressSpace,
    this.azureApiVersion,
    this.bgpCommunities,
    this.ddosProtectionPlan,
    this.dhcpOptions,
    bool? enableDdosProtection,
    bool? enableVmProtection,
    this.encryption,
    this.etag,
    this.extendedLocation,
    this.flowLogs,
    this.flowTimeoutInMinutes,
    this.id,
    this.ipAllocations,
    this.location,
    this.name,
    this.privateEndpointVNetPolicies,
    this.provisioningState,
    this.resourceGuid,
    this.subnets,
    this.tags,
    this.type,
    this.virtualNetworkPeerings,
  }) : enableDdosProtection = enableDdosProtection ?? false,
       enableVmProtection = enableVmProtection ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'bgpCommunities': ?bgpCommunities?.toMap(),
      'ddosProtectionPlan': ?ddosProtectionPlan?.toMap(),
      'dhcpOptions': ?dhcpOptions?.toMap(),
      'enableDdosProtection': ?enableDdosProtection,
      'enableVmProtection': ?enableVmProtection,
      'encryption': ?encryption?.toMap(),
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'flowLogs': ?switch (flowLogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FlowLogResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'flowTimeoutInMinutes': ?flowTimeoutInMinutes,
      'id': ?id,
      'ipAllocations': ?switch (ipAllocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'privateEndpointVNetPolicies': ?privateEndpointVNetPolicies,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
      'virtualNetworkPeerings': ?switch (virtualNetworkPeerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkPeeringVirtualNetworkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeNullableObject(
        map['addressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpCommunities: pulumi.decodeNullableObject(
        map['bgpCommunities'],
        VirtualNetworkBgpCommunitiesResponse.fromMap,
      ),
      ddosProtectionPlan: pulumi.decodeNullableObject(
        map['ddosProtectionPlan'],
        SubResourceResponse.fromMap,
      ),
      dhcpOptions: pulumi.decodeNullableObject(
        map['dhcpOptions'],
        DhcpOptionsResponse.fromMap,
      ),
      enableDdosProtection: pulumi.decodeOptional(
        map['enableDdosProtection'],
        pulumi.decodeBool,
      ),
      enableVmProtection: pulumi.decodeOptional(
        map['enableVmProtection'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        VirtualNetworkEncryptionResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      flowLogs: pulumi.decodeOptional(
        map['flowLogs'],
        (value) => pulumi.decodeObjectList(value, FlowLogResponse.fromMap),
      ),
      flowTimeoutInMinutes: pulumi.decodeOptional(
        map['flowTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAllocations: pulumi.decodeOptional(
        map['ipAllocations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointVNetPolicies: pulumi.decodeOptional(
        map['privateEndpointVNetPolicies'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkPeerings: pulumi.decodeOptional(
        map['virtualNetworkPeerings'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPeeringVirtualNetworkResponse.fromMap,
        ),
      ),
    );
  }
}
