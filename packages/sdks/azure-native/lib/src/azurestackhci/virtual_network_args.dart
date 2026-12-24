// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'virtual_network_properties_dhcp_options.dart';
import 'virtual_network_properties_subnets.dart';

/// {@template pulumi_azurestackhci_virtual_network_args_doc}
/// The set of arguments for VirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_virtual_network_args_doc}
class const VirtualNetworkArgs({
  /// DhcpOptions contains an array of DNS servers available to VMs deployed in the virtual network. Standard DHCP option for a subnet overrides VNET DHCP options.
  final pulumi.Input<VirtualNetworkPropertiesDhcpOptions?>? dhcpOptions,

  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Type of the network
  final pulumi.Input<dynamic>? networkType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Subnet - list of subnets under the virtual network
  final pulumi.Input<List<VirtualNetworkPropertiesSubnets>?>? subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual network
  final pulumi.Input<String?>? virtualNetworkName,

  /// name of the network switch to be used for VMs
  final pulumi.Input<String?>? vmSwitchName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesDhcpOptions,
            Map<String, dynamic>
          >(dhcpOptions, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'networkType': ?networkType,
      'resourceGroupName': resourceGroupName,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesSubnets>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesSubnets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'virtualNetworkName': ?virtualNetworkName,
      'vmSwitchName': ?vmSwitchName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptions: pulumi.decodeOptionalObjectInput(
        map['dhcpOptions'],
        VirtualNetworkPropertiesDhcpOptions.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesSubnets.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkName: pulumi.decodeOptionalInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
      vmSwitchName: pulumi.decodeOptionalInput(
        map['vmSwitchName'],
        pulumi.decodeString,
      ),
    );
  }
}
