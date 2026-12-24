// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_get_route_get_route_args_doc}
/// Arguments for getRoute.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_route_get_route_args_doc}
class const GetRouteArgs({
  /// EC2 Carrier Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? carrierGatewayId,

  /// Core network ARN of the Route belonging to the Route Table.
  final pulumi.Input<String?>? coreNetworkArn,

  /// CIDR block of the Route belonging to the Route Table.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// IPv6 CIDR block of the Route belonging to the Route Table.
  final pulumi.Input<String?>? destinationIpv6CidrBlock,

  /// ID of a managed prefix list destination of the Route belonging to the Route Table.
  final pulumi.Input<String?>? destinationPrefixListId,

  /// Egress Only Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? egressOnlyGatewayId,

  /// Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? gatewayId,

  /// Instance ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? instanceId,

  /// Local Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? localGatewayId,

  /// NAT Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? natGatewayId,

  /// Network Interface ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? networkInterfaceId,

  /// ODB network ARN of the Route belonging to the Route Table.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the specific Route Table containing the Route entry.
  required final pulumi.Input<String> routeTableId,

  /// EC2 Transit Gateway ID of the Route belonging to the Route Table.
  final pulumi.Input<String?>? transitGatewayId,

  /// VPC Peering Connection ID of the Route belonging to the Route Table.
  ///
  /// The arguments of this data source act as filters for querying the available Route in the current region. The given filters must match exactly oneRoute whose data will be exported as attributes.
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
      'instanceId': ?instanceId,
      'localGatewayId': ?localGatewayId,
      'natGatewayId': ?natGatewayId,
      'networkInterfaceId': ?networkInterfaceId,
      'odbNetworkArn': ?odbNetworkArn,
      'region': ?region,
      'routeTableId': routeTableId,
      'transitGatewayId': ?transitGatewayId,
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
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeOptionalInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
