// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action_configuration_bundle_static_override.dart';
import 'agentcore_gateway_rule_action_configuration_bundle_weighted_override.dart';

class const AgentcoreGatewayRuleActionConfigurationBundle({
  /// Statically override the configuration bundle used for the matched request.
  final pulumi.Input<
    AgentcoreGatewayRuleActionConfigurationBundleStaticOverride?
  >?
  staticOverride,

  /// Distribute the request across two configuration bundle versions by weight.
  final pulumi.Input<
    AgentcoreGatewayRuleActionConfigurationBundleWeightedOverride?
  >?
  weightedOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'staticOverride':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionConfigurationBundleStaticOverride,
            Map<String, dynamic>
          >(staticOverride, (value) => value.toMap()),
      'weightedOverride':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionConfigurationBundleWeightedOverride,
            Map<String, dynamic>
          >(weightedOverride, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticOverride: pulumi.decodeOptionalObjectInput(
        map['staticOverride'],
        AgentcoreGatewayRuleActionConfigurationBundleStaticOverride.fromMap,
      ),
      weightedOverride: pulumi.decodeOptionalObjectInput(
        map['weightedOverride'],
        AgentcoreGatewayRuleActionConfigurationBundleWeightedOverride.fromMap,
      ),
    );
  }
}
