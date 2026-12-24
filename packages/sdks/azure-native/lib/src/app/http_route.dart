// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_action.dart';
import 'http_route_match.dart';

/// Http Routes configuration, including paths to match on and whether or not rewrites are to be done.
class const HttpRoute({
  /// Once route is matched, what is the desired action
  final pulumi.Input<HttpRouteAction?>? action,

  /// Conditions route will match on
  final pulumi.Input<HttpRouteMatch?>? match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        HttpRouteAction.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        HttpRouteMatch.fromMap,
      ),
    );
  }
}
