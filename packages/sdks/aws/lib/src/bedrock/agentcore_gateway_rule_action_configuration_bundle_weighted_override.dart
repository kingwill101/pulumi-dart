// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action_configuration_bundle_weighted_override_traffic_split.dart';

class const AgentcoreGatewayRuleActionConfigurationBundleWeightedOverride({
  /// Exactly two `trafficSplit` blocks describing the two variants.
  final pulumi.Input<
    List<
      AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplit
    >?
  >?
  trafficSplits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trafficSplits':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplit
            >,
            List<Map<String, dynamic>>
          >(
            trafficSplits,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trafficSplits: pulumi.decodeOptionalInput(
        map['trafficSplits'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplit
              .fromMap,
        ),
      ),
    );
  }
}
