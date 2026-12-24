// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_main_route_table_association_main_route_table_association_args_doc}
/// The set of arguments for MainRouteTableAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_main_route_table_association_main_route_table_association_args_doc}
class const MainRouteTableAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Route Table to set as the new main route table for the target VPC
  required final pulumi.Input<String> routeTableId,

  /// ID of the VPC whose main route table should be set
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'routeTableId': routeTableId,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
