// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'logical_network_properties_dhcp_options.dart';
import 'subnet.dart';

/// {@template pulumi_azurestackhci_logical_network_args_doc}
/// The set of arguments for LogicalNetwork.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_logical_network_args_doc}
class const LogicalNetworkArgs({
  /// DhcpOptions contains an array of DNS servers available to VMs deployed in the logical network. Standard DHCP option for a subnet overrides logical network DHCP options.
  final pulumi.Input<LogicalNetworkPropertiesDhcpOptions?>? dhcpOptions,

  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the logical network
  final pulumi.Input<String?>? logicalNetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Subnet - list of subnets under the logical network
  final pulumi.Input<List<Subnet>?>? subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// name of the network switch to be used for VMs
  final pulumi.Input<String?>? vmSwitchName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LogicalNetworkPropertiesDhcpOptions,
            Map<String, dynamic>
          >(dhcpOptions, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'logicalNetworkName': ?logicalNetworkName,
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
      'vmSwitchName': ?vmSwitchName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptions: pulumi.decodeOptionalObjectInput(
        map['dhcpOptions'],
        LogicalNetworkPropertiesDhcpOptions.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicalNetworkName: pulumi.decodeOptionalInput(
        map['logicalNetworkName'],
        pulumi.decodeString,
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
      vmSwitchName: pulumi.decodeOptionalInput(
        map['vmSwitchName'],
        pulumi.decodeString,
      ),
    );
  }
}
