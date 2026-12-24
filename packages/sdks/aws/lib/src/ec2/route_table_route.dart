// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteTableRoute({
  /// Identifier of a carrier gateway. This attribute can only be used when the VPC contains a subnet which is associated with a Wavelength Zone.
  final pulumi.Input<String?>? carrierGatewayId,

  /// The CIDR block of the route.
  final pulumi.Input<String?>? cidrBlock,

  /// ARN of a core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// The ID of a managed prefix list destination of the route.
  ///
  /// One of the following target arguments must be supplied:
  final pulumi.Input<String?>? destinationPrefixListId,

  /// Identifier of a VPC Egress Only Internet Gateway.
  final pulumi.Input<String?>? egressOnlyGatewayId,

  /// Identifier of a VPC internet gateway, virtual private gateway, or `local`. `local` routes cannot be created but can be adopted or imported. See the example above.
  final pulumi.Input<String?>? gatewayId,

  /// The Ipv6 CIDR block of the route.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// Identifier of a Outpost local gateway.
  final pulumi.Input<String?>? localGatewayId,

  /// Identifier of a VPC NAT gateway.
  final pulumi.Input<String?>? natGatewayId,

  /// Identifier of an EC2 network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// ARN of an ODB network.
  final pulumi.Input<String?>? odbNetworkArn,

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
      'cidrBlock': ?cidrBlock,
      'coreNetworkArn': ?coreNetworkArn,
      'destinationPrefixListId': ?destinationPrefixListId,
      'egressOnlyGatewayId': ?egressOnlyGatewayId,
      'gatewayId': ?gatewayId,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'localGatewayId': ?localGatewayId,
      'natGatewayId': ?natGatewayId,
      'networkInterfaceId': ?networkInterfaceId,
      'odbNetworkArn': ?odbNetworkArn,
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
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      coreNetworkArn: pulumi.decodeOptionalInput(
        map['coreNetworkArn'],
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
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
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
