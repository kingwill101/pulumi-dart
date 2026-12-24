// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ippool.dart';
import 'network_security_group_arm_reference.dart';
import 'route_table.dart';
import 'subnet_ip_configuration_reference.dart';

/// Properties of the subnet.
class const Subnet({
  /// The address prefix for the subnet: Cidr for this subnet - IPv4, IPv6.
  final pulumi.Input<String?>? addressPrefix,

  /// List of address prefixes for the subnet.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// IPAllocationMethod - The IP address allocation method. Possible values include: 'Static', 'Dynamic'
  final pulumi.Input<dynamic>? ipAllocationMethod,

  /// IPConfigurationReferences - list of IPConfigurationReferences
  final pulumi.Input<List<SubnetIpConfigurationReference>?>?
  ipConfigurationReferences,

  /// network associated pool of IP Addresses
  final pulumi.Input<List<IPPool>?>? ipPools,

  /// Name - The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// NetworkSecurityGroup - Network Security Group attached to the logical network.
  final pulumi.Input<NetworkSecurityGroupArmReference?>? networkSecurityGroup,

  /// Route table resource.
  final pulumi.Input<RouteTable?>? routeTable,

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
            List<SubnetIpConfigurationReference>,
            List<Map<String, dynamic>>
          >(
            ipConfigurationReferences,
            (value) =>
                pulumi.Input.encodeList<
                  SubnetIpConfigurationReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPPool>,
            List<Map<String, dynamic>>
          >(
            ipPools,
            (value) => pulumi.Input.encodeList<IPPool, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroupArmReference,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<RouteTable, Map<String, dynamic>>(
            routeTable,
            (value) => value.toMap(),
          ),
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
        (value) => value,
      ),
      ipConfigurationReferences: pulumi.decodeOptionalInput(
        map['ipConfigurationReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          SubnetIpConfigurationReference.fromMap,
        ),
      ),
      ipPools: pulumi.decodeOptionalInput(
        map['ipPools'],
        (value) => pulumi.decodeObjectList(value, IPPool.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupArmReference.fromMap,
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTable.fromMap,
      ),
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
