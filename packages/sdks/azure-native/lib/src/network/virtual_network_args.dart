// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'dhcp_options.dart';
import 'extended_location.dart';
import 'sub_resource.dart';
import 'subnet.dart';
import 'virtual_network_bgp_communities.dart';
import 'virtual_network_encryption.dart';
import 'virtual_network_peering.dart';

/// {@template pulumi_network_virtual_network_args_doc}
/// The set of arguments for VirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_args_doc}
class VirtualNetworkArgs {
  /// The AddressSpace that contains an array of IP address ranges that can be used by subnets.
  final pulumi.Input<AddressSpace?>? addressSpace;

  /// Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
  final pulumi.Input<VirtualNetworkBgpCommunities?>? bgpCommunities;

  /// The DDoS protection plan associated with the virtual network.
  final pulumi.Input<SubResource?>? ddosProtectionPlan;

  /// The dhcpOptions that contains an array of DNS servers available to VMs deployed in the virtual network.
  final pulumi.Input<DhcpOptions?>? dhcpOptions;

  /// Indicates if DDoS protection is enabled for all the protected resources in the virtual network. It requires a DDoS protection plan associated with the resource.
  final pulumi.Input<bool?>? enableDdosProtection;

  /// Indicates if VM protection is enabled for all the subnets in the virtual network.
  final pulumi.Input<bool?>? enableVmProtection;

  /// Indicates if encryption is enabled on virtual network and if VM without encryption is allowed in encrypted VNet.
  final pulumi.Input<VirtualNetworkEncryption?>? encryption;

  /// The extended location of the virtual network.
  final pulumi.Input<ExtendedLocation?>? extendedLocation;

  /// The FlowTimeout value (in minutes) for the Virtual Network
  final pulumi.Input<int?>? flowTimeoutInMinutes;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// Array of IpAllocation which reference this VNET.
  final pulumi.Input<List<SubResource>?>? ipAllocations;

  /// Resource location.
  final pulumi.Input<String?>? location;

  /// Private Endpoint VNet Policies.
  final pulumi.Input<dynamic>? privateEndpointVNetPolicies;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// A list of subnets in a Virtual Network.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<Subnet>?>? subnets;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The name of the virtual network.
  final pulumi.Input<String?>? virtualNetworkName;

  /// A list of peerings in a Virtual Network.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<VirtualNetworkPeering>?>? virtualNetworkPeerings;

  /// Creates a new [VirtualNetworkArgs].
  /// [addressSpace] The AddressSpace that contains an array of IP address ranges that can be used by subnets.
  /// [bgpCommunities] Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
  /// [ddosProtectionPlan] The DDoS protection plan associated with the virtual network.
  /// [dhcpOptions] The dhcpOptions that contains an array of DNS servers available to VMs deployed in the virtual network.
  /// [enableDdosProtection] Indicates if DDoS protection is enabled for all the protected resources in the virtual network. It requires a DDoS protection plan associated with the resource.
  /// [enableVmProtection] Indicates if VM protection is enabled for all the subnets in the virtual network.
  /// [encryption] Indicates if encryption is enabled on virtual network and if VM without encryption is allowed in encrypted VNet.
  /// [extendedLocation] The extended location of the virtual network.
  /// [flowTimeoutInMinutes] The FlowTimeout value (in minutes) for the Virtual Network
  /// [id] Resource ID.
  /// [ipAllocations] Array of IpAllocation which reference this VNET.
  /// [location] Resource location.
  /// [privateEndpointVNetPolicies] Private Endpoint VNet Policies.
  /// [resourceGroupName] The name of the resource group.
  /// [subnets] A list of subnets in a Virtual Network.
  /// [tags] Resource tags.
  /// [virtualNetworkName] The name of the virtual network.
  /// [virtualNetworkPeerings] A list of peerings in a Virtual Network.
  new({
    this.addressSpace,
    this.bgpCommunities,
    this.ddosProtectionPlan,
    this.dhcpOptions,
    pulumi.Input<bool?>? enableDdosProtection,
    pulumi.Input<bool?>? enableVmProtection,
    this.encryption,
    this.extendedLocation,
    this.flowTimeoutInMinutes,
    this.id,
    this.ipAllocations,
    this.location,
    this.privateEndpointVNetPolicies,
    required this.resourceGroupName,
    this.subnets,
    this.tags,
    this.virtualNetworkName,
    this.virtualNetworkPeerings,
  }) : enableDdosProtection =
           enableDdosProtection ?? pulumi.Input.fromValue(false),
       enableVmProtection = enableVmProtection ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(addressSpace, (value) => value.toMap()),
      'bgpCommunities':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkBgpCommunities,
            Map<String, dynamic>
          >(bgpCommunities, (value) => value.toMap()),
      'ddosProtectionPlan':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(ddosProtectionPlan, (value) => value.toMap()),
      'dhcpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DhcpOptions,
            Map<String, dynamic>
          >(dhcpOptions, (value) => value.toMap()),
      'enableDdosProtection': ?enableDdosProtection,
      'enableVmProtection': ?enableVmProtection,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'flowTimeoutInMinutes': ?flowTimeoutInMinutes,
      'id': ?id,
      'ipAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            ipAllocations,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'privateEndpointVNetPolicies': ?privateEndpointVNetPolicies,
      'resourceGroupName': resourceGroupName,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) => pulumi.Input.encodeList<Subnet, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tags': ?tags,
      'virtualNetworkName': ?virtualNetworkName,
      'virtualNetworkPeerings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPeering>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkPeerings,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPeering,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalObjectInput(
        map['addressSpace'],
        AddressSpace.fromMap,
      ),
      bgpCommunities: pulumi.decodeOptionalObjectInput(
        map['bgpCommunities'],
        VirtualNetworkBgpCommunities.fromMap,
      ),
      ddosProtectionPlan: pulumi.decodeOptionalObjectInput(
        map['ddosProtectionPlan'],
        SubResource.fromMap,
      ),
      dhcpOptions: pulumi.decodeOptionalObjectInput(
        map['dhcpOptions'],
        DhcpOptions.fromMap,
      ),
      enableDdosProtection: pulumi.decodeOptionalInput(
        map['enableDdosProtection'],
        pulumi.decodeBool,
      ),
      enableVmProtection: pulumi.decodeOptionalInput(
        map['enableVmProtection'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VirtualNetworkEncryption.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      flowTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['flowTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAllocations: pulumi.decodeOptionalInput(
        map['ipAllocations'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateEndpointVNetPolicies: pulumi.decodeOptionalInput(
        map['privateEndpointVNetPolicies'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, Subnet.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkName: pulumi.decodeOptionalInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
      virtualNetworkPeerings: pulumi.decodeOptionalInput(
        map['virtualNetworkPeerings'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkPeering.fromMap),
      ),
    );
  }
}
