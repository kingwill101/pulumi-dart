// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_route_action_networkservices_v1beta1.dart';
import 'tcp_route_route_match_networkservices_v1beta1.dart';

/// Specifies how to match traffic and how to route traffic when traffic is matched.
class const TcpRouteRouteRuleNetworkservicesV1beta1({
  /// The detailed rule defining how to route matched traffic.
  required final pulumi.Input<TcpRouteRouteActionNetworkservicesV1beta1> action,

  /// Optional. RouteMatch defines the predicate used to match requests to a given action. Multiple match types are "OR"ed for evaluation. If no routeMatch field is specified, this rule will unconditionally match traffic.
  final pulumi.Input<List<TcpRouteRouteMatchNetworkservicesV1beta1>?>? matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            TcpRouteRouteActionNetworkservicesV1beta1,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<TcpRouteRouteMatchNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  TcpRouteRouteMatchNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        TcpRouteRouteActionNetworkservicesV1beta1.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          TcpRouteRouteMatchNetworkservicesV1beta1.fromMap,
        ),
      ),
    );
  }
}
