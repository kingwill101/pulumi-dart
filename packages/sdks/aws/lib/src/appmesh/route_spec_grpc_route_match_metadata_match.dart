// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_grpc_route_match_metadata_match_range.dart';

class const RouteSpecGrpcRouteMatchMetadataMatch({
  /// Exact query parameter to match on.
  final pulumi.Input<String?>? exact,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Object that specifies the range of numbers that the header value sent by the client must be included in. See `spec.http_route.match.header.match.range` Block for details.
  final pulumi.Input<RouteSpecGrpcRouteMatchMetadataMatchRange?>? range,

  /// Regex used to match the path.
  final pulumi.Input<String?>? regex,

  /// Header value sent by the client must end with the specified characters.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exact': ?exact,
      'prefix': ?prefix,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRouteMatchMetadataMatchRange,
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
        RouteSpecGrpcRouteMatchMetadataMatchRange.fromMap,
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
