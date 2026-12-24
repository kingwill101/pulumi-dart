// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_match_header_match.dart';

class const GetGatewayRouteSpecHttp2RouteMatchHeader({
  required final pulumi.Input<bool> invert,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteMatchHeaderMatch>
  >
  matches,

  /// Name of the gateway route.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invert': invert,
      'matches':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchHeaderMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchHeaderMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invert: pulumi.decodeInput(map['invert'], pulumi.decodeBool),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchHeaderMatch.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
