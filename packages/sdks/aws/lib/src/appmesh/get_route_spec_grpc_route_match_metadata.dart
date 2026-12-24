// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_match_metadata_match.dart';

class const GetRouteSpecGrpcRouteMatchMetadata({
  required final pulumi.Input<bool> invert,
  required final pulumi.Input<List<GetRouteSpecGrpcRouteMatchMetadataMatch>>
  matches,

  /// Name of the route.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invert': invert,
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteMatchMetadataMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteMatchMetadataMatch,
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
          GetRouteSpecGrpcRouteMatchMetadataMatch.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
