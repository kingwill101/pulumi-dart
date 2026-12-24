// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_grpc_route_match_metadata_match.dart';

class const RouteSpecGrpcRouteMatchMetadata({
  /// Whether to match on the opposite of the `match` method and value. Default is `false`.
  final pulumi.Input<bool?>? invert,

  /// Criteria for determining a TCP request match. See `spec.tcp_route.match` Block for details.
  final pulumi.Input<RouteSpecGrpcRouteMatchMetadataMatch?>? match,

  /// Name to use for the route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invert': ?invert,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRouteMatchMetadataMatch,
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
        RouteSpecGrpcRouteMatchMetadataMatch.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
