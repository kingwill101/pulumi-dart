// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_match_header_match.dart';

class const GatewayRouteSpecHttpRouteMatchHeader({
  /// If `true`, the match is on the opposite of the `match` method and value. Default is `false`.
  final pulumi.Input<bool?>? invert,
  final pulumi.Input<GatewayRouteSpecHttpRouteMatchHeaderMatch?>? match,

  /// Name to use for the gateway route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invert': ?invert,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteMatchHeaderMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invert: pulumi.decodeOptionalInput(map['invert'], pulumi.decodeBool),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        GatewayRouteSpecHttpRouteMatchHeaderMatch.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
