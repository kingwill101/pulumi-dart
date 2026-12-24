// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_arm_reference.dart';
import 'network_security_group_arm_reference.dart';
import 'route_table.dart';

/// VirtualNetwork subnet resource
class const VirtualNetworkSubnetProperties({
  /// Subnet CIDR
  required final pulumi.Input<String> addressPrefix,

  /// Nat Gateway attached to the subnet for non-vnet traffic.
  final pulumi.Input<NatGatewayArmReference?>? natGateway,

  /// Network Security Group attached to the subnet.
  final pulumi.Input<NetworkSecurityGroupArmReference?>? networkSecurityGroup,

  /// RouteTable defining custom routes for the subnet.
  final pulumi.Input<RouteTable?>? routeTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewayArmReference,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        NatGatewayArmReference.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupArmReference.fromMap,
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTable.fromMap,
      ),
    );
  }
}
