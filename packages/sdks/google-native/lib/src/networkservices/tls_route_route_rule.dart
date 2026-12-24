// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_route_action.dart';
import 'tls_route_route_match.dart';

/// Specifies how to match traffic and how to route traffic when traffic is matched.
class const TlsRouteRouteRule({
  /// The detailed rule defining how to route matched traffic.
  required final pulumi.Input<TlsRouteRouteAction> action,

  /// RouteMatch defines the predicate used to match requests to a given action. Multiple match types are "OR"ed for evaluation.
  required final pulumi.Input<List<TlsRouteRouteMatch>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<TlsRouteRouteAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<TlsRouteRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TlsRouteRouteAction.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(value, TlsRouteRouteMatch.fromMap),
      ),
    );
  }
}
