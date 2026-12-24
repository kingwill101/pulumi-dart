// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http2_route_action_weighted_target.dart';

class const RouteSpecHttp2RouteAction({
  /// Targets that traffic is routed to when a request matches the route. You can specify one or more targets and their relative weights with which to distribute traffic. See `spec.tcp_route.action.weighted_target` Block for details.
  required final pulumi.Input<List<RouteSpecHttp2RouteActionWeightedTarget>>
  weightedTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weightedTargets':
          pulumi.Input.mapInputValue<
            List<RouteSpecHttp2RouteActionWeightedTarget>,
            List<Map<String, dynamic>>
          >(
            weightedTargets,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecHttp2RouteActionWeightedTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      weightedTargets: pulumi.decodeInput(
        map['weightedTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteSpecHttp2RouteActionWeightedTarget.fromMap,
        ),
      ),
    );
  }
}
