// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http_route_match_header.dart';
import 'route_spec_http_route_match_path.dart';
import 'route_spec_http_route_match_query_parameter.dart';

class const RouteSpecHttpRouteMatch({
  /// Client request headers to match on. See `spec.http_route.match.header` Block for details.
  final pulumi.Input<List<RouteSpecHttpRouteMatchHeader>?>? headers,

  /// Client request header method to match on. Valid values: `GET`, `HEAD`, `POST`, `PUT`, `DELETE`, `CONNECT`, `OPTIONS`, `TRACE`, `PATCH`.
  final pulumi.Input<String?>? method,

  /// Client request path to match on. See `spec.http_route.match.path` Block for details.
  final pulumi.Input<RouteSpecHttpRouteMatchPath?>? path,

  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Client request query parameters to match on. See `spec.http_route.match.query_parameter` Block for details.
  final pulumi.Input<List<RouteSpecHttpRouteMatchQueryParameter>?>?
  queryParameters,

  /// Client request header scheme to match on. Valid values: `http`, `https`.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteSpecHttpRouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecHttpRouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method': ?method,
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttpRouteMatchPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'port': ?port,
      'prefix': ?prefix,
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteSpecHttpRouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecHttpRouteMatchQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteSpecHttpRouteMatchHeader.fromMap,
        ),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        RouteSpecHttpRouteMatchPath.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteSpecHttpRouteMatchQueryParameter.fromMap,
        ),
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
