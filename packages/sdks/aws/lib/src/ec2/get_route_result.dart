// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_igw_firewall.dart';

/// Result data returned by getRoute.
class const GetRouteResult({
  final String? carrierGatewayId,
  final String? coreNetworkArn,
  final String? destinationCidrBlock,
  final String? destinationIpv6CidrBlock,
  final String? destinationPrefixListId,
  final String? egressOnlyGatewayId,
  final String? gatewayId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Automated Internet Firewall that inspects traffic for the route. Only set for routes that target an internet gateway or egress-only internet gateway in a VPC that has a firewall.
  final List<GetRouteIgwFirewall>? igwFirewalls,
  final String? instanceId,
  final String? localGatewayId,
  final String? natGatewayId,
  final String? networkInterfaceId,
  final String? odbNetworkArn,
  final String? region,
  final String? routeTableId,
  final String? transitGatewayId,
  final String? vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierGatewayId': ?carrierGatewayId,
      'coreNetworkArn': ?coreNetworkArn,
      'destinationCidrBlock': ?destinationCidrBlock,
      'destinationIpv6CidrBlock': ?destinationIpv6CidrBlock,
      'destinationPrefixListId': ?destinationPrefixListId,
      'egressOnlyGatewayId': ?egressOnlyGatewayId,
      'gatewayId': ?gatewayId,
      'id': ?id,
      'igwFirewalls': ?switch (igwFirewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouteIgwFirewall, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'instanceId': ?instanceId,
      'localGatewayId': ?localGatewayId,
      'natGatewayId': ?natGatewayId,
      'networkInterfaceId': ?networkInterfaceId,
      'odbNetworkArn': ?odbNetworkArn,
      'region': ?region,
      'routeTableId': ?routeTableId,
      'transitGatewayId': ?transitGatewayId,
      'vpcPeeringConnectionId': ?vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierGatewayId: pulumi.decodeOptional(
        map['carrierGatewayId'],
        pulumi.decodeString,
      ),
      coreNetworkArn: pulumi.decodeOptional(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      destinationCidrBlock: pulumi.decodeOptional(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      destinationIpv6CidrBlock: pulumi.decodeOptional(
        map['destinationIpv6CidrBlock'],
        pulumi.decodeString,
      ),
      destinationPrefixListId: pulumi.decodeOptional(
        map['destinationPrefixListId'],
        pulumi.decodeString,
      ),
      egressOnlyGatewayId: pulumi.decodeOptional(
        map['egressOnlyGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      igwFirewalls: pulumi.decodeOptional(
        map['igwFirewalls'],
        (value) => pulumi.decodeObjectList(value, GetRouteIgwFirewall.fromMap),
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      localGatewayId: pulumi.decodeOptional(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeOptional(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptional(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      odbNetworkArn: pulumi.decodeOptional(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeOptional(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeOptional(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
