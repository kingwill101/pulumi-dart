// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_route_table_association_timeouts.dart';

/// Input properties used for looking up and filtering DefaultRouteTableAssociation resources.
class const DefaultRouteTableAssociationState({
  final pulumi.Input<String?>? originalDefaultRouteTableId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<DefaultRouteTableAssociationTimeouts?>? timeouts,

  /// ID of the Transit Gateway to change the default association route table on.
  final pulumi.Input<String?>? transitGatewayId,

  /// ID of the Transit Gateway Route Table to be made the default association route table.
  final pulumi.Input<String?>? transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originalDefaultRouteTableId': ?originalDefaultRouteTableId,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRouteTableAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitGatewayId': ?transitGatewayId,
      'transitGatewayRouteTableId': ?transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originalDefaultRouteTableId: pulumi.decodeOptionalInput(
        map['originalDefaultRouteTableId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DefaultRouteTableAssociationTimeouts.fromMap,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
