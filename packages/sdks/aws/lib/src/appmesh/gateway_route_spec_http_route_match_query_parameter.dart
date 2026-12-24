// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_match_query_parameter_match.dart';

class const GatewayRouteSpecHttpRouteMatchQueryParameter({
  final pulumi.Input<GatewayRouteSpecHttpRouteMatchQueryParameterMatch?>? match,

  /// Name to use for the gateway route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteMatchQueryParameterMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        GatewayRouteSpecHttpRouteMatchQueryParameterMatch.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
