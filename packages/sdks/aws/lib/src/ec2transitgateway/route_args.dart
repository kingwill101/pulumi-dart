// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_route_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_route_route_args_doc}
class const RouteArgs({
  /// Indicates whether to drop traffic that matches this route (default to `false`).
  final pulumi.Input<bool?>? blackhole,

  /// IPv4 or IPv6 RFC1924 CIDR used for destination matches. Routing decisions are based on the most specific match.
  required final pulumi.Input<String> destinationCidrBlock,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of EC2 Transit Gateway Attachment (required if `blackhole` is set to false).
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// Identifier of EC2 Transit Gateway Route Table.
  required final pulumi.Input<String> transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blackhole': ?blackhole,
      'destinationCidrBlock': destinationCidrBlock,
      'region': ?region,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayRouteTableId': transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blackhole: pulumi.decodeOptionalInput(
        map['blackhole'],
        pulumi.decodeBool,
      ),
      destinationCidrBlock: pulumi.decodeInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayRouteTableId: pulumi.decodeInput(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
