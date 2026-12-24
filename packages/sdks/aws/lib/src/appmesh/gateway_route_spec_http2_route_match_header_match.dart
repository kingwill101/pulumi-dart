// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http2_route_match_header_match_range.dart';

class const GatewayRouteSpecHttp2RouteMatchHeaderMatch({
  /// Exact query parameter to match on.
  final pulumi.Input<String?>? exact,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Object that specifies the range of numbers that the header value sent by the client must be included in. See `spec.http2_route.match.header.match.range` Block for details.
  final pulumi.Input<GatewayRouteSpecHttp2RouteMatchHeaderMatchRange?>? range,

  /// Regex used to match the path.
  final pulumi.Input<String?>? regex,

  /// Specified ending characters of the host name to match on.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exact': ?exact,
      'prefix': ?prefix,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2RouteMatchHeaderMatchRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'regex': ?regex,
      'suffix': ?suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      range: pulumi.decodeOptionalObjectInput(
        map['range'],
        GatewayRouteSpecHttp2RouteMatchHeaderMatchRange.fromMap,
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
