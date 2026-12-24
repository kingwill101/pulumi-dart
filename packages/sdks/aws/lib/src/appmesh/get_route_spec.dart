// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route.dart';
import 'get_route_spec_http2_route.dart';
import 'get_route_spec_http_route.dart';
import 'get_route_spec_tcp_route.dart';

class const GetRouteSpec({
  required final pulumi.Input<List<GetRouteSpecGrpcRoute>> grpcRoutes,
  required final pulumi.Input<List<GetRouteSpecHttp2Route>> http2Routes,
  required final pulumi.Input<List<GetRouteSpecHttpRoute>> httpRoutes,
  required final pulumi.Input<int> priority,
  required final pulumi.Input<List<GetRouteSpecTcpRoute>> tcpRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcRoutes':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRoute>,
            List<Map<String, dynamic>>
          >(
            grpcRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'http2Routes':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2Route>,
            List<Map<String, dynamic>>
          >(
            http2Routes,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2Route,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpRoutes':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRoute>,
            List<Map<String, dynamic>>
          >(
            httpRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'tcpRoutes':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRoute>,
            List<Map<String, dynamic>>
          >(
            tcpRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcRoutes: pulumi.decodeInput(
        map['grpcRoutes'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecGrpcRoute.fromMap),
      ),
      http2Routes: pulumi.decodeInput(
        map['http2Routes'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecHttp2Route.fromMap),
      ),
      httpRoutes: pulumi.decodeInput(
        map['httpRoutes'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecHttpRoute.fromMap),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      tcpRoutes: pulumi.decodeInput(
        map['tcpRoutes'],
        (value) => pulumi.decodeObjectList(value, GetRouteSpecTcpRoute.fromMap),
      ),
    );
  }
}
