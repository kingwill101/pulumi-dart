// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_igw_firewall.dart';

/// Input properties used for looking up and filtering Route resources.
class const RouteState({
  /// Identifier of a carrier gateway. This attribute can only be used when the VPC contains a subnet which is associated with a Wavelength Zone.
  final pulumi.Input<String?>? carrierGatewayId,

  /// ARN of a core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// The destination CIDR block.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// The destination IPv6 CIDR block.
  final pulumi.Input<String?>? destinationIpv6CidrBlock,

  /// The ID of a managed prefix list destination.
  ///
  /// One of the following target arguments must be supplied:
  final pulumi.Input<String?>? destinationPrefixListId,

  /// Identifier of a VPC Egress Only Internet Gateway.
  final pulumi.Input<String?>? egressOnlyGatewayId,

  /// Identifier of a VPC internet gateway or a virtual private gateway. Specify `local` when updating a previously imported local route.
  final pulumi.Input<String?>? gatewayId,

  /// Automated Internet Firewall that inspects traffic for the route. Only set for routes that target an internet gateway or egress-only internet gateway in a VPC that has a firewall. The route target stays the gateway.
  final pulumi.Input<List<RouteIgwFirewall>?>? igwFirewalls,

  /// Identifier of an EC2 instance.
  final pulumi.Input<String?>? instanceId,

  /// The AWS account ID of the owner of the EC2 instance.
  final pulumi.Input<String?>? instanceOwnerId,

  /// Identifier of a Outpost local gateway.
  final pulumi.Input<String?>? localGatewayId,

  /// Identifier of a VPC NAT gateway.
  final pulumi.Input<String?>? natGatewayId,

  /// Identifier of an EC2 network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// ARN of an ODB network.
  final pulumi.Input<String?>? odbNetworkArn,

  /// How the route was created - `CreateRouteTable`, `CreateRoute` or `EnableVgwRoutePropagation`.
  final pulumi.Input<String?>? origin,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the routing table.
  ///
  /// One of the following destination arguments must be supplied:
  final pulumi.Input<String?>? routeTableId,

  /// The state of the route - `active` or `blackhole`.
  final pulumi.Input<String?>? state,

  /// Identifier of an EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,

  /// Identifier of a VPC Endpoint.
  final pulumi.Input<String?>? vpcEndpointId,

  /// Identifier of a VPC peering connection.
  ///
  /// Note that the default route, mapping the VPC's CIDR block to "local", is created implicitly and cannot be specified.
  final pulumi.Input<String?>? vpcPeeringConnectionId,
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
      'igwFirewalls':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteIgwFirewall>,
            List<Map<String, dynamic>>
          >(
            igwFirewalls,
            (value) =>
                pulumi.Input.encodeList<RouteIgwFirewall, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'instanceId': ?instanceId,
      'instanceOwnerId': ?instanceOwnerId,
      'localGatewayId': ?localGatewayId,
      'natGatewayId': ?natGatewayId,
      'networkInterfaceId': ?networkInterfaceId,
      'odbNetworkArn': ?odbNetworkArn,
      'origin': ?origin,
      'region': ?region,
      'routeTableId': ?routeTableId,
      'state': ?state,
      'transitGatewayId': ?transitGatewayId,
      'vpcEndpointId': ?vpcEndpointId,
      'vpcPeeringConnectionId': ?vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierGatewayId: pulumi.decodeOptionalInput(
        map['carrierGatewayId'],
        pulumi.decodeString,
      ),
      coreNetworkArn: pulumi.decodeOptionalInput(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      destinationIpv6CidrBlock: pulumi.decodeOptionalInput(
        map['destinationIpv6CidrBlock'],
        pulumi.decodeString,
      ),
      destinationPrefixListId: pulumi.decodeOptionalInput(
        map['destinationPrefixListId'],
        pulumi.decodeString,
      ),
      egressOnlyGatewayId: pulumi.decodeOptionalInput(
        map['egressOnlyGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      igwFirewalls: pulumi.decodeOptionalInput(
        map['igwFirewalls'],
        (value) => pulumi.decodeObjectList(value, RouteIgwFirewall.fromMap),
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceOwnerId: pulumi.decodeOptionalInput(
        map['instanceOwnerId'],
        pulumi.decodeString,
      ),
      localGatewayId: pulumi.decodeOptionalInput(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeOptionalInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeOptionalInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeOptionalInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
