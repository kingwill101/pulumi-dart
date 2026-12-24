// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_stateless_custom_action_action_definition_publish_metric_action.dart';

class const FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition({
  /// Configuration block describing the stateless inspection criteria that publishes the specified metrics to Amazon CloudWatch for the matching packet. You can pair this custom action with any of the standard stateless rule actions. See `publishMetricAction` Block below for details.
  required final pulumi.Input<
    FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction
  >
  publishMetricAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMetricAction':
          pulumi.Input.mapInputValue<
            FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction,
            Map<String, dynamic>
          >(publishMetricAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMetricAction: pulumi.decodeObjectInput(
        map['publishMetricAction'],
        FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction
            .fromMap,
      ),
    );
  }
}
