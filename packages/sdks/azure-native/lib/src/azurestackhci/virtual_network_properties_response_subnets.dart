// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_response_ip_configuration_references.dart';
import 'virtual_network_properties_response_route_table.dart';

/// Subnet subnet in a virtual network resource.
class const VirtualNetworkPropertiesResponseSubnets({
  /// Cidr for this subnet - IPv4, IPv6
  final pulumi.Input<String?>? addressPrefix,

  /// AddressPrefixes - List of address prefixes for the subnet.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// IPAllocationMethod - The IP address allocation method. Possible values include: 'Static', 'Dynamic'
  final pulumi.Input<String?>? ipAllocationMethod,

  /// IPConfigurationReferences - list of IPConfigurationReferences
  final pulumi.Input<
    List<VirtualNetworkPropertiesResponseIpConfigurationReferences>?
  >?
  ipConfigurationReferences,

  /// Name - The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// RouteTable for the subnet
  final pulumi.Input<VirtualNetworkPropertiesResponseRouteTable?>? routeTable,

  /// Vlan to use for the subnet
  final pulumi.Input<int?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixes': ?addressPrefixes,
      'ipAllocationMethod': ?ipAllocationMethod,
      'ipConfigurationReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesResponseIpConfigurationReferences>,
            List<Map<String, dynamic>>
          >(
            ipConfigurationReferences,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesResponseIpConfigurationReferences,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesResponseRouteTable,
            Map<String, dynamic>
          >(routeTable, (value) => value.toMap()),
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAllocationMethod: pulumi.decodeOptionalInput(
        map['ipAllocationMethod'],
        pulumi.decodeString,
      ),
      ipConfigurationReferences: pulumi.decodeOptionalInput(
        map['ipConfigurationReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesResponseIpConfigurationReferences.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        VirtualNetworkPropertiesResponseRouteTable.fromMap,
      ),
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
