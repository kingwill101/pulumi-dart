// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_action_response.dart';
import 'http_route_match_response.dart';

/// Http Routes configuration, including paths to match on and whether or not rewrites are to be done.
class const HttpRouteResponse({
  /// Once route is matched, what is the desired action
  final pulumi.Input<HttpRouteActionResponse?>? action,

  /// Conditions route will match on
  final pulumi.Input<HttpRouteMatchResponse?>? match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteMatchResponse,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        HttpRouteActionResponse.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        HttpRouteMatchResponse.fromMap,
      ),
    );
  }
}
