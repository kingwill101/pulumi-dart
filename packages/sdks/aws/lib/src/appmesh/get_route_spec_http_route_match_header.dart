// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http_route_match_header_match.dart';

class const GetRouteSpecHttpRouteMatchHeader({
  required final pulumi.Input<bool> invert,
  required final pulumi.Input<List<GetRouteSpecHttpRouteMatchHeaderMatch>>
  matches,

  /// Name of the route.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invert': invert,
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteMatchHeaderMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteMatchHeaderMatch,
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
          GetRouteSpecHttpRouteMatchHeaderMatch.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
