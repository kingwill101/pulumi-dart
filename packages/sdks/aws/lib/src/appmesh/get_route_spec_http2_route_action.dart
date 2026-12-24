// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http2_route_action_weighted_target.dart';

class const GetRouteSpecHttp2RouteAction({
  required final pulumi.Input<List<GetRouteSpecHttp2RouteActionWeightedTarget>>
  weightedTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weightedTargets':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteActionWeightedTarget>,
            List<Map<String, dynamic>>
          >(
            weightedTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteActionWeightedTarget,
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
          GetRouteSpecHttp2RouteActionWeightedTarget.fromMap,
        ),
      ),
    );
  }
}
