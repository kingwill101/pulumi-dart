// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_match_header.dart';
import 'get_gateway_route_spec_http2_route_match_hostname.dart';
import 'get_gateway_route_spec_http2_route_match_path.dart';
import 'get_gateway_route_spec_http2_route_match_query_parameter.dart';

class const GetGatewayRouteSpecHttp2RouteMatch({
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteMatchHeader>>
  headers,
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteMatchHostname>>
  hostnames,
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteMatchPath>>
  paths,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteMatchQueryParameter>
  >
  queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostnames':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchHostname>,
            List<Map<String, dynamic>>
          >(
            hostnames,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchHostname,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'paths':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': port,
      'prefix': prefix,
      'queryParameters':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchHeader.fromMap,
        ),
      ),
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchHostname.fromMap,
        ),
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchPath.fromMap,
        ),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchQueryParameter.fromMap,
        ),
      ),
    );
  }
}
