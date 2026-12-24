// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action_configuration_bundle_weighted_override_traffic_split_configuration_bundle.dart';

class const AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplit({
  /// Reference to the configuration bundle for this variant.
  final pulumi.Input<
    AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplitConfigurationBundle?
  >?
  configurationBundle,

  /// Description of the rule. Between 1 and 256 characters.
  final pulumi.Input<String?>? description,

  /// Up to 25 key/value metadata pairs describing this variant.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Name of this variant. Between 1 and 64 characters; alphanumeric with internal hyphens.
  required final pulumi.Input<String> name,

  /// Percentage of traffic routed to this variant, between 1 and 99.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationBundle':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplitConfigurationBundle,
            Map<String, dynamic>
          >(configurationBundle, (value) => value.toMap()),
      'description': ?description,
      'metadata': ?metadata,
      'name': name,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationBundle: pulumi.decodeOptionalObjectInput(
        map['configurationBundle'],
        AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplitConfigurationBundle
            .fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
