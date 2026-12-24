// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_stateless_custom_action_action_definition_publish_metric_action_dimension.dart';

class const FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricAction({
  /// Set of configuration blocks describing dimension settings to use for Amazon CloudWatch custom metrics. See `dimension` Block below for more details.
  required final pulumi.Input<
    List<
      FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimension
    >
  >
  dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<
              FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimension
            >,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimension
              .fromMap,
        ),
      ),
    );
  }
}
