// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_server_propagation_timeouts.dart';

/// Input properties used for looking up and filtering RouteServerPropagation resources.
class const RouteServerPropagationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier for the route server to be associated.
  final pulumi.Input<String?>? routeServerId,

  /// ID of the route table to which route server will propagate routes.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? routeTableId,
  final pulumi.Input<RouteServerPropagationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'routeServerId': ?routeServerId,
      'routeTableId': ?routeTableId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerPropagationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeServerId: pulumi.decodeOptionalInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeOptionalInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RouteServerPropagationTimeouts.fromMap,
      ),
    );
  }
}
