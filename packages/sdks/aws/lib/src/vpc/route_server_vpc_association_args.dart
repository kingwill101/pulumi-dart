// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_server_vpc_association_timeouts.dart';

/// {@template pulumi_vpc_route_server_vpc_association_route_server_vpc_association_args_doc}
/// The set of arguments for RouteServerVpcAssociation.
/// {@endtemplate}
/// {@macro pulumi_vpc_route_server_vpc_association_route_server_vpc_association_args_doc}
class const RouteServerVpcAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier for the route server to be associated.
  required final pulumi.Input<String> routeServerId,
  final pulumi.Input<RouteServerVpcAssociationTimeouts?>? timeouts,

  /// ID of the VPC to associate with the route server.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'routeServerId': routeServerId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerVpcAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeServerId: pulumi.decodeInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RouteServerVpcAssociationTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
