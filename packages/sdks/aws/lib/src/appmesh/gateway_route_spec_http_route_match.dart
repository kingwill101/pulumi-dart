// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_match_header.dart';
import 'gateway_route_spec_http_route_match_hostname.dart';
import 'gateway_route_spec_http_route_match_path.dart';
import 'gateway_route_spec_http_route_match_query_parameter.dart';

class const GatewayRouteSpecHttpRouteMatch({
  /// Client request headers to match on. See `spec.http2_route.match.header` Block for details.
  final pulumi.Input<List<GatewayRouteSpecHttpRouteMatchHeader>?>? headers,

  /// Host name to match on. See `spec.http2_route.match.hostname` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRouteMatchHostname?>? hostname,

  /// Client request path to match on. See `spec.http2_route.match.path` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRouteMatchPath?>? path,

  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Client request query parameters to match on. See `spec.http2_route.match.query_parameter` Block for details.
  final pulumi.Input<List<GatewayRouteSpecHttpRouteMatchQueryParameter>?>?
  queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayRouteSpecHttpRouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayRouteSpecHttpRouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteMatchHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteMatchPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'port': ?port,
      'prefix': ?prefix,
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayRouteSpecHttpRouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayRouteSpecHttpRouteMatchQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayRouteSpecHttpRouteMatchHeader.fromMap,
        ),
      ),
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        GatewayRouteSpecHttpRouteMatchHostname.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        GatewayRouteSpecHttpRouteMatchPath.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayRouteSpecHttpRouteMatchQueryParameter.fromMap,
        ),
      ),
    );
  }
}
