// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_match_query_parameter_match.dart';

class const GetGatewayRouteSpecHttpRouteMatchQueryParameter({
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteMatchQueryParameterMatch>
  >
  matches,

  /// Name of the gateway route.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matches':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatchQueryParameterMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatchQueryParameterMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteMatchQueryParameterMatch.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
