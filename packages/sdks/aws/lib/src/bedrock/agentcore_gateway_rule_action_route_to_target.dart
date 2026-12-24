// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action_route_to_target_static_route.dart';
import 'agentcore_gateway_rule_action_route_to_target_weighted_route.dart';

class const AgentcoreGatewayRuleActionRouteToTarget({
  /// Route all matching requests to a single named gateway target.
  final pulumi.Input<AgentcoreGatewayRuleActionRouteToTargetStaticRoute?>?
  staticRoute,

  /// Distribute requests across two named targets by weight.
  final pulumi.Input<AgentcoreGatewayRuleActionRouteToTargetWeightedRoute?>?
  weightedRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'staticRoute':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionRouteToTargetStaticRoute,
            Map<String, dynamic>
          >(staticRoute, (value) => value.toMap()),
      'weightedRoute':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionRouteToTargetWeightedRoute,
            Map<String, dynamic>
          >(weightedRoute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticRoute: pulumi.decodeOptionalObjectInput(
        map['staticRoute'],
        AgentcoreGatewayRuleActionRouteToTargetStaticRoute.fromMap,
      ),
      weightedRoute: pulumi.decodeOptionalObjectInput(
        map['weightedRoute'],
        AgentcoreGatewayRuleActionRouteToTargetWeightedRoute.fromMap,
      ),
    );
  }
}
