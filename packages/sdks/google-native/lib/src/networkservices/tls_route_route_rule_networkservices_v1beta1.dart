// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_route_action_networkservices_v1beta1.dart';
import 'tls_route_route_match_networkservices_v1beta1.dart';

/// Specifies how to match traffic and how to route traffic when traffic is matched.
class const TlsRouteRouteRuleNetworkservicesV1beta1({
  /// The detailed rule defining how to route matched traffic.
  required final pulumi.Input<TlsRouteRouteActionNetworkservicesV1beta1> action,

  /// RouteMatch defines the predicate used to match requests to a given action. Multiple match types are "OR"ed for evaluation.
  required final pulumi.Input<List<TlsRouteRouteMatchNetworkservicesV1beta1>>
  matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            TlsRouteRouteActionNetworkservicesV1beta1,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          pulumi.Input.mapInputValue<
            List<TlsRouteRouteMatchNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRouteMatchNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TlsRouteRouteActionNetworkservicesV1beta1.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsRouteRouteMatchNetworkservicesV1beta1.fromMap,
        ),
      ),
    );
  }
}
