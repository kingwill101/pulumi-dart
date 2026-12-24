// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_stateless_custom_action_action_definition_publish_metric_action.dart';

class const GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition({
  /// Stateless inspection criteria that publishes the specified metrics to Amazon CloudWatch for the matching packet. See `publishMetricAction` Block below.
  required final pulumi.Input<
    List<
      GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction
    >
  >
  publishMetricActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMetricActions':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction
            >,
            List<Map<String, dynamic>>
          >(
            publishMetricActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMetricActions: pulumi.decodeInput(
        map['publishMetricActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction
              .fromMap,
        ),
      ),
    );
  }
}
