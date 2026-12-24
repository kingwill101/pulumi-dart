// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_grpc_route_action_target.dart';

class const GetGatewayRouteSpecGrpcRouteAction({
  required final pulumi.Input<List<GetGatewayRouteSpecGrpcRouteActionTarget>>
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targets':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecGrpcRouteActionTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecGrpcRouteActionTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecGrpcRouteActionTarget.fromMap,
        ),
      ),
    );
  }
}
