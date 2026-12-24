// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http_route_match_query_parameter_match.dart';

class const RouteSpecHttpRouteMatchQueryParameter({
  /// Criteria for determining a TCP request match. See `spec.tcp_route.match` Block for details.
  final pulumi.Input<RouteSpecHttpRouteMatchQueryParameterMatch?>? match,

  /// Name to use for the route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttpRouteMatchQueryParameterMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        RouteSpecHttpRouteMatchQueryParameterMatch.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
