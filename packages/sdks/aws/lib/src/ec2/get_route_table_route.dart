// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteTableRoute({
  /// ID of the Carrier Gateway.
  required final pulumi.Input<String> carrierGatewayId,

  /// CIDR block of the route.
  required final pulumi.Input<String> cidrBlock,

  /// ARN of the core network.
  required final pulumi.Input<String> coreNetworkArn,

  /// The ID of a managed prefix list destination of the route.
  required final pulumi.Input<String> destinationPrefixListId,

  /// ID of the Egress Only Internet Gateway.
  required final pulumi.Input<String> egressOnlyGatewayId,

  /// ID of an Internet Gateway or Virtual Private Gateway which is connected to the Route Table (not exported if not passed as a parameter).
  required final pulumi.Input<String> gatewayId,

  /// EC2 instance ID.
  required final pulumi.Input<String> instanceId,

  /// IPv6 CIDR block of the route.
  required final pulumi.Input<String> ipv6CidrBlock,

  /// Local Gateway ID.
  required final pulumi.Input<String> localGatewayId,

  /// NAT Gateway ID.
  required final pulumi.Input<String> natGatewayId,

  /// ID of the elastic network interface (eni) to use.
  required final pulumi.Input<String> networkInterfaceId,

  /// ARN of the ODB network.
  required final pulumi.Input<String> odbNetworkArn,

  /// EC2 Transit Gateway ID.
  required final pulumi.Input<String> transitGatewayId,

  /// VPC Endpoint ID.
  required final pulumi.Input<String> vpcEndpointId,

  /// VPC Peering ID.
  required final pulumi.Input<String> vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierGatewayId': carrierGatewayId,
      'cidrBlock': cidrBlock,
      'coreNetworkArn': coreNetworkArn,
      'destinationPrefixListId': destinationPrefixListId,
      'egressOnlyGatewayId': egressOnlyGatewayId,
      'gatewayId': gatewayId,
      'instanceId': instanceId,
      'ipv6CidrBlock': ipv6CidrBlock,
      'localGatewayId': localGatewayId,
      'natGatewayId': natGatewayId,
      'networkInterfaceId': networkInterfaceId,
      'odbNetworkArn': odbNetworkArn,
      'transitGatewayId': transitGatewayId,
      'vpcEndpointId': vpcEndpointId,
      'vpcPeeringConnectionId': vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierGatewayId: pulumi.decodeInput(
        map['carrierGatewayId'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      coreNetworkArn: pulumi.decodeInput(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      destinationPrefixListId: pulumi.decodeInput(
        map['destinationPrefixListId'],
        pulumi.decodeString,
      ),
      egressOnlyGatewayId: pulumi.decodeInput(
        map['egressOnlyGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      ipv6CidrBlock: pulumi.decodeInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      localGatewayId: pulumi.decodeInput(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      odbNetworkArn: pulumi.decodeInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
