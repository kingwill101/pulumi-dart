// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_networkcloud_l3_network_args_doc}
/// The set of arguments for L3Network.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_l3_network_args_doc}
class L3NetworkArgs {
  /// The extended location of the cluster associated with the resource.
  final pulumi.Input<ExtendedLocation> extendedLocation;

  /// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The indicator of whether or not to disable IPAM allocation on the network attachment definition injected into the Hybrid AKS Cluster.
  final pulumi.Input<dynamic>? hybridAksIpamEnabled;

  /// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The network plugin type for Hybrid AKS.
  final pulumi.Input<dynamic>? hybridAksPluginType;

  /// The default interface name for this L3 network in the virtual machine. This name can be overridden by the name supplied in the network attachment configuration of that virtual machine.
  final pulumi.Input<String?>? interfaceName;

  /// The type of the IP address allocation, defaulted to "DualStack".
  final pulumi.Input<dynamic>? ipAllocationType;

  /// The IPV4 prefix (CIDR) assigned to this L3 network. Required when the IP allocation type
  /// is IPV4 or DualStack.
  final pulumi.Input<String?>? ipv4ConnectedPrefix;

  /// The IPV6 prefix (CIDR) assigned to this L3 network. Required when the IP allocation type
  /// is IPV6 or DualStack.
  final pulumi.Input<String?>? ipv6ConnectedPrefix;

  /// The resource ID of the Network Fabric l3IsolationDomain.
  final pulumi.Input<String> l3IsolationDomainId;

  /// The name of the L3 network.
  final pulumi.Input<String?>? l3NetworkName;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The VLAN from the l3IsolationDomain that is used for this network.
  final pulumi.Input<double> vlan;

  /// Creates a new [L3NetworkArgs].
  /// [extendedLocation] The extended location of the cluster associated with the resource.
  /// [hybridAksIpamEnabled] Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The indicator of whether or not to disable IPAM allocation on the network attachment definition injected into the Hybrid AKS Cluster.
  /// [hybridAksPluginType] Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The network plugin type for Hybrid AKS.
  /// [interfaceName] The default interface name for this L3 network in the virtual machine. This name can be overridden by the name supplied in the network attachment configuration of that virtual machine.
  /// [ipAllocationType] The type of the IP address allocation, defaulted to "DualStack".
  /// [ipv4ConnectedPrefix] The IPV4 prefix (CIDR) assigned to this L3 network. Required when the IP allocation type
  /// [ipv6ConnectedPrefix] The IPV6 prefix (CIDR) assigned to this L3 network. Required when the IP allocation type
  /// [l3IsolationDomainId] The resource ID of the Network Fabric l3IsolationDomain.
  /// [l3NetworkName] The name of the L3 network.
  /// [location] The geo-location where the resource lives
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  /// [vlan] The VLAN from the l3IsolationDomain that is used for this network.
  new({
    required this.extendedLocation,
    pulumi.Input<dynamic>? hybridAksIpamEnabled,
    pulumi.Input<dynamic>? hybridAksPluginType,
    this.interfaceName,
    pulumi.Input<dynamic>? ipAllocationType,
    this.ipv4ConnectedPrefix,
    this.ipv6ConnectedPrefix,
    required this.l3IsolationDomainId,
    this.l3NetworkName,
    this.location,
    required this.resourceGroupName,
    this.tags,
    required this.vlan,
  }) : hybridAksIpamEnabled =
           hybridAksIpamEnabled ?? pulumi.Input.fromValue('True'),
       hybridAksPluginType =
           hybridAksPluginType ?? pulumi.Input.fromValue('SRIOV'),
       ipAllocationType =
           ipAllocationType ?? pulumi.Input.fromValue('DualStack');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'hybridAksIpamEnabled': ?hybridAksIpamEnabled,
      'hybridAksPluginType': ?hybridAksPluginType,
      'interfaceName': ?interfaceName,
      'ipAllocationType': ?ipAllocationType,
      'ipv4ConnectedPrefix': ?ipv4ConnectedPrefix,
      'ipv6ConnectedPrefix': ?ipv6ConnectedPrefix,
      'l3IsolationDomainId': l3IsolationDomainId,
      'l3NetworkName': ?l3NetworkName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vlan': vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hybridAksIpamEnabled: pulumi.decodeOptionalInput(
        map['hybridAksIpamEnabled'],
        (value) => value,
      ),
      hybridAksPluginType: pulumi.decodeOptionalInput(
        map['hybridAksPluginType'],
        (value) => value,
      ),
      interfaceName: pulumi.decodeOptionalInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ipAllocationType: pulumi.decodeOptionalInput(
        map['ipAllocationType'],
        (value) => value,
      ),
      ipv4ConnectedPrefix: pulumi.decodeOptionalInput(
        map['ipv4ConnectedPrefix'],
        pulumi.decodeString,
      ),
      ipv6ConnectedPrefix: pulumi.decodeOptionalInput(
        map['ipv6ConnectedPrefix'],
        pulumi.decodeString,
      ),
      l3IsolationDomainId: pulumi.decodeInput(
        map['l3IsolationDomainId'],
        pulumi.decodeString,
      ),
      l3NetworkName: pulumi.decodeOptionalInput(
        map['l3NetworkName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlan: pulumi.decodeInput(map['vlan'], pulumi.decodeNumber),
    );
  }
}
