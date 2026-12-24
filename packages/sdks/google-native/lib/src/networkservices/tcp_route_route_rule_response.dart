// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_route_action_response.dart';
import 'tcp_route_route_match_response.dart';

/// Specifies how to match traffic and how to route traffic when traffic is matched.
class const TcpRouteRouteRuleResponse({
  /// The detailed rule defining how to route matched traffic.
  required final pulumi.Input<TcpRouteRouteActionResponse> action,

  /// Optional. RouteMatch defines the predicate used to match requests to a given action. Multiple match types are "OR"ed for evaluation. If no routeMatch field is specified, this rule will unconditionally match traffic.
  required final pulumi.Input<List<TcpRouteRouteMatchResponse>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            TcpRouteRouteActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          pulumi.Input.mapInputValue<
            List<TcpRouteRouteMatchResponse>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TcpRouteRouteMatchResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TcpRouteRouteActionResponse.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, TcpRouteRouteMatchResponse.fromMap),
      ),
    );
  }
}
