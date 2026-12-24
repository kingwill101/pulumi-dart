// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_grpc_route_action.dart';
import 'get_gateway_route_spec_grpc_route_match.dart';

class const GetGatewayRouteSpecGrpcRoute({
  required final pulumi.Input<List<GetGatewayRouteSpecGrpcRouteAction>> actions,
  required final pulumi.Input<List<GetGatewayRouteSpecGrpcRouteMatch>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecGrpcRouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecGrpcRouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecGrpcRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecGrpcRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecGrpcRouteAction.fromMap,
        ),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecGrpcRouteMatch.fromMap,
        ),
      ),
    );
  }
}
