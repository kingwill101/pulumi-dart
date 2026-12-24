// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_match_header_response.dart';
import 'http_route_match_path_response.dart';

/// Describes a rule for http route matching.
class const HttpRouteMatchRuleResponse({
  /// headers and their values to match in request.
  final pulumi.Input<List<HttpRouteMatchHeaderResponse>?>? headers,

  /// Path to match for routing.
  required final pulumi.Input<HttpRouteMatchPathResponse> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteMatchHeaderResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteMatchHeaderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path':
          pulumi.Input.mapInputValue<
            HttpRouteMatchPathResponse,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteMatchHeaderResponse.fromMap,
        ),
      ),
      path: pulumi.decodeObjectInput(
        map['path'],
        HttpRouteMatchPathResponse.fromMap,
      ),
    );
  }
}
