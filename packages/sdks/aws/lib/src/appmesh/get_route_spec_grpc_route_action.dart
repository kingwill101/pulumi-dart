// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_action_weighted_target.dart';

class const GetRouteSpecGrpcRouteAction({
  required final pulumi.Input<List<GetRouteSpecGrpcRouteActionWeightedTarget>>
  weightedTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weightedTargets':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteActionWeightedTarget>,
            List<Map<String, dynamic>>
          >(
            weightedTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteActionWeightedTarget,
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
          GetRouteSpecGrpcRouteActionWeightedTarget.fromMap,
        ),
      ),
    );
  }
}
