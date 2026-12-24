// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http2_route_match_header.dart';
import 'get_route_spec_http2_route_match_path.dart';
import 'get_route_spec_http2_route_match_query_parameter.dart';

class const GetRouteSpecHttp2RouteMatch({
  required final pulumi.Input<List<GetRouteSpecHttp2RouteMatchHeader>> headers,
  required final pulumi.Input<String> method,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteMatchPath>> paths,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteMatchQueryParameter>>
  queryParameters,
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method': method,
      'paths':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteMatchPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteMatchPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': port,
      'prefix': prefix,
      'queryParameters':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteMatchQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scheme': scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteMatchHeader.fromMap,
        ),
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteMatchPath.fromMap,
        ),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      queryParameters: pulumi.decodeInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteMatchQueryParameter.fromMap,
        ),
      ),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
    );
  }
}
