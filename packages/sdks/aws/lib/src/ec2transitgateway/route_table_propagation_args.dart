// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_route_table_propagation_route_table_propagation_args_doc}
/// The set of arguments for RouteTablePropagation.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_route_table_propagation_route_table_propagation_args_doc}
class const RouteTablePropagationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of EC2 Transit Gateway Attachment.
  required final pulumi.Input<String> transitGatewayAttachmentId,

  /// Identifier of EC2 Transit Gateway Route Table.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
      'transitGatewayRouteTableId': transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeInput(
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
