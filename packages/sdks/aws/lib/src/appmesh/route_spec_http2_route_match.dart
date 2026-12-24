// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http2_route_match_header.dart';
import 'route_spec_http2_route_match_path.dart';
import 'route_spec_http2_route_match_query_parameter.dart';

class const RouteSpecHttp2RouteMatch({
  /// Client request headers to match on. See `spec.http_route.match.header` Block for details.
  final pulumi.Input<List<RouteSpecHttp2RouteMatchHeader>?>? headers,

  /// Client request header method to match on. Valid values: `GET`, `HEAD`, `POST`, `PUT`, `DELETE`, `CONNECT`, `OPTIONS`, `TRACE`, `PATCH`.
  final pulumi.Input<String?>? method,

  /// Client request path to match on. See `spec.http_route.match.path` Block for details.
  final pulumi.Input<RouteSpecHttp2RouteMatchPath?>? path,

  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Client request query parameters to match on. See `spec.http_route.match.query_parameter` Block for details.
  final pulumi.Input<List<RouteSpecHttp2RouteMatchQueryParameter>?>?
  queryParameters,

  /// Client request header scheme to match on. Valid values: `http`, `https`.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteSpecHttp2RouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecHttp2RouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method': ?method,
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2RouteMatchPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'port': ?port,
      'prefix': ?prefix,
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteSpecHttp2RouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecHttp2RouteMatchQueryParameter,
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
          RouteSpecHttp2RouteMatchHeader.fromMap,
        ),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        RouteSpecHttp2RouteMatchPath.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteSpecHttp2RouteMatchQueryParameter.fromMap,
        ),
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
