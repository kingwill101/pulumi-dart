// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_action.dart';
import 'get_gateway_route_spec_http2_route_match.dart';

class const GetGatewayRouteSpecHttp2Route({
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteAction>>
  actions,
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteMatch>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatch,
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
          GetGatewayRouteSpecHttp2RouteAction.fromMap,
        ),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatch.fromMap,
        ),
      ),
    );
  }
}
