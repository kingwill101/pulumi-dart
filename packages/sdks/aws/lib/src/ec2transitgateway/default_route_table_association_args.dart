// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_route_table_association_timeouts.dart';

/// {@template pulumi_ec2transitgateway_default_route_table_association_default_route_table_association_args_doc}
/// The set of arguments for DefaultRouteTableAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_default_route_table_association_default_route_table_association_args_doc}
class const DefaultRouteTableAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<DefaultRouteTableAssociationTimeouts?>? timeouts,

  /// ID of the Transit Gateway to change the default association route table on.
  required final pulumi.Input<String> transitGatewayId,

  /// ID of the Transit Gateway Route Table to be made the default association route table.
  required final pulumi.Input<String> transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRouteTableAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitGatewayId': transitGatewayId,
      'transitGatewayRouteTableId': transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DefaultRouteTableAssociationTimeouts.fromMap,
      ),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayRouteTableId: pulumi.decodeInput(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
