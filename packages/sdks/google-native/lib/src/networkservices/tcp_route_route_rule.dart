// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_route_action.dart';
import 'tcp_route_route_match.dart';

/// Specifies how to match traffic and how to route traffic when traffic is matched.
class const TcpRouteRouteRule({
  /// The detailed rule defining how to route matched traffic.
  required final pulumi.Input<TcpRouteRouteAction> action,

  /// Optional. RouteMatch defines the predicate used to match requests to a given action. Multiple match types are "OR"ed for evaluation. If no routeMatch field is specified, this rule will unconditionally match traffic.
  final pulumi.Input<List<TcpRouteRouteMatch>?>? matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<TcpRouteRouteAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<TcpRouteRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TcpRouteRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TcpRouteRouteAction.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(value, TcpRouteRouteMatch.fromMap),
      ),
    );
  }
}
