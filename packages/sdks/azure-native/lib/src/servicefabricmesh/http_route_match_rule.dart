// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_match_header.dart';
import 'http_route_match_path.dart';

/// Describes a rule for http route matching.
class const HttpRouteMatchRule({
  /// headers and their values to match in request.
  final pulumi.Input<List<HttpRouteMatchHeader>?>? headers,

  /// Path to match for routing.
  required final pulumi.Input<HttpRouteMatchPath> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path':
          pulumi.Input.mapInputValue<HttpRouteMatchPath, Map<String, dynamic>>(
            path,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HttpRouteMatchHeader.fromMap),
      ),
      path: pulumi.decodeObjectInput(map['path'], HttpRouteMatchPath.fromMap),
    );
  }
}
