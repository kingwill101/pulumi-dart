// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_match_header.dart';
import 'get_gateway_route_spec_http_route_match_hostname.dart';
import 'get_gateway_route_spec_http_route_match_path.dart';
import 'get_gateway_route_spec_http_route_match_query_parameter.dart';

class const GetGatewayRouteSpecHttpRouteMatch({
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteMatchHeader>>
  headers,
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteMatchHostname>>
  hostnames,
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteMatchPath>>
  paths,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteMatchQueryParameter>
  >
  queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostnames':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatchHostname>,
            List<Map<String, dynamic>>
          >(
            hostnames,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatchHostname,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'paths':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatchPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatchPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': port,
      'prefix': prefix,
      'queryParameters':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatchQueryParameter,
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
          GetGatewayRouteSpecHttpRouteMatchHeader.fromMap,
        ),
      ),
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteMatchHostname.fromMap,
        ),
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteMatchPath.fromMap,
        ),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteMatchQueryParameter.fromMap,
        ),
      ),
    );
  }
}
