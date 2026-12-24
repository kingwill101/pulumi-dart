// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_rule_action.dart';
import 'tls_route_rule_match.dart';

class const TlsRouteRule({
  /// Required. A detailed rule defining how to route traffic.
  /// Structure is documented below.
  required final pulumi.Input<TlsRouteRuleAction> action,

  /// Matches define the predicate used to match requests to a given action.
  /// Structure is documented below.
  required final pulumi.Input<List<TlsRouteRuleMatch>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<TlsRouteRuleAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<TlsRouteRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TlsRouteRuleAction.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(value, TlsRouteRuleMatch.fromMap),
      ),
    );
  }
}
