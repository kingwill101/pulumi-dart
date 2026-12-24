// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_local_gateway_route_local_gateway_route_args_doc}
/// The set of arguments for LocalGatewayRoute.
/// {@endtemplate}
/// {@macro pulumi_ec2_local_gateway_route_local_gateway_route_args_doc}
class const LocalGatewayRouteArgs({
  /// IPv4 CIDR range used for destination matches. Routing decisions are based on the most specific match.
  required final pulumi.Input<String> destinationCidrBlock,

  /// Identifier of EC2 Local Gateway Route Table.
  required final pulumi.Input<String> localGatewayRouteTableId,

  /// Identifier of EC2 Local Gateway Virtual Interface Group.
  required final pulumi.Input<String> localGatewayVirtualInterfaceGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': destinationCidrBlock,
      'localGatewayRouteTableId': localGatewayRouteTableId,
      'localGatewayVirtualInterfaceGroupId':
          localGatewayVirtualInterfaceGroupId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableId: pulumi.decodeInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceGroupId: pulumi.decodeInput(
        map['localGatewayVirtualInterfaceGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
