// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action_configuration_bundle.dart';
import 'agentcore_gateway_rule_action_route_to_target.dart';

class const AgentcoreGatewayRuleAction({
  /// Reference to the configuration bundle for this variant.
  final pulumi.Input<AgentcoreGatewayRuleActionConfigurationBundle?>?
  configurationBundle,

  /// Route requests to a gateway target when the rule's conditions match. See routeToTarget below.
  final pulumi.Input<AgentcoreGatewayRuleActionRouteToTarget?>? routeToTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationBundle':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionConfigurationBundle,
            Map<String, dynamic>
          >(configurationBundle, (value) => value.toMap()),
      'routeToTarget':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionRouteToTarget,
            Map<String, dynamic>
          >(routeToTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationBundle: pulumi.decodeOptionalObjectInput(
        map['configurationBundle'],
        AgentcoreGatewayRuleActionConfigurationBundle.fromMap,
      ),
      routeToTarget: pulumi.decodeOptionalObjectInput(
        map['routeToTarget'],
        AgentcoreGatewayRuleActionRouteToTarget.fromMap,
      ),
    );
  }
}
