// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_tcp_route_action_weighted_target.dart';

class const GetRouteSpecTcpRouteAction({
  required final pulumi.Input<List<GetRouteSpecTcpRouteActionWeightedTarget>>
  weightedTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weightedTargets':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRouteActionWeightedTarget>,
            List<Map<String, dynamic>>
          >(
            weightedTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRouteActionWeightedTarget,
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
          GetRouteSpecTcpRouteActionWeightedTarget.fromMap,
        ),
      ),
    );
  }
}
