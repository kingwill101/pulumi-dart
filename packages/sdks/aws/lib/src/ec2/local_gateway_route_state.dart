// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocalGatewayRoute resources.
class const LocalGatewayRouteState({
  /// IPv4 CIDR range used for destination matches. Routing decisions are based on the most specific match.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// Identifier of EC2 Local Gateway Route Table.
  final pulumi.Input<String?>? localGatewayRouteTableId,

  /// Identifier of EC2 Local Gateway Virtual Interface Group.
  final pulumi.Input<String?>? localGatewayVirtualInterfaceGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': ?destinationCidrBlock,
      'localGatewayRouteTableId': ?localGatewayRouteTableId,
      'localGatewayVirtualInterfaceGroupId':
          ?localGatewayVirtualInterfaceGroupId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceGroupId: pulumi.decodeOptionalInput(
        map['localGatewayVirtualInterfaceGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
