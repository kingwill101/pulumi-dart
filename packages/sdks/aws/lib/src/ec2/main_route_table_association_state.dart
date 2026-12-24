// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MainRouteTableAssociation resources.
class const MainRouteTableAssociationState({
  /// Original route table ID, used internally; see __Notes__ below
  final pulumi.Input<String?>? originalRouteTableId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Route Table to set as the new main route table for the target VPC
  final pulumi.Input<String?>? routeTableId,

  /// ID of the VPC whose main route table should be set
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originalRouteTableId': ?originalRouteTableId,
      'region': ?region,
      'routeTableId': ?routeTableId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originalRouteTableId: pulumi.decodeOptionalInput(
        map['originalRouteTableId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeOptionalInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
