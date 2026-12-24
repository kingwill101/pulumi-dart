// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_route_table_association_route_table_association_args_doc}
/// The set of arguments for RouteTableAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_route_table_association_route_table_association_args_doc}
class const RouteTableAssociationArgs({
  /// The gateway ID to create an association. Conflicts with `subnetId`.
  final pulumi.Input<String?>? gatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the routing table to associate with.
  ///
  /// &gt; **NOTE:** Please note that one of either `subnetId` or `gatewayId` is required.
  required final pulumi.Input<String> routeTableId,

  /// The subnet ID to create an association. Conflicts with `gatewayId`.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayId': ?gatewayId,
      'region': ?region,
      'routeTableId': routeTableId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
