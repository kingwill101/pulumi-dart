// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_grpc_route.dart';
import 'get_gateway_route_spec_http2_route.dart';
import 'get_gateway_route_spec_http_route.dart';

class const GetGatewayRouteSpec({
  required final pulumi.Input<List<GetGatewayRouteSpecGrpcRoute>> grpcRoutes,
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2Route>> http2Routes,
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRoute>> httpRoutes,
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcRoutes':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecGrpcRoute>,
            List<Map<String, dynamic>>
          >(
            grpcRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecGrpcRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'http2Routes':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2Route>,
            List<Map<String, dynamic>>
          >(
            http2Routes,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2Route,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpRoutes':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRoute>,
            List<Map<String, dynamic>>
          >(
            httpRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcRoutes: pulumi.decodeInput(
        map['grpcRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecGrpcRoute.fromMap,
        ),
      ),
      http2Routes: pulumi.decodeInput(
        map['http2Routes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2Route.fromMap,
        ),
      ),
      httpRoutes: pulumi.decodeInput(
        map['httpRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRoute.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
