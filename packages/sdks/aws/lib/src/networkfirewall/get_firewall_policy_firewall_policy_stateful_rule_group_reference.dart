// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_stateful_rule_group_reference_override.dart';

class const GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference({
  /// Whether deep threat inspection is enabled for active threat defense managed rule groups.
  required final pulumi.Input<String> deepThreatInspection,

  /// Override values applied to the rule group. See `override` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride>
  >
  overrides,

  /// Integer setting that indicates the order in which the stateless rule groups are run in a single policy.
  required final pulumi.Input<int> priority,

  /// ARN of the stateless rule group.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deepThreatInspection': deepThreatInspection,
      'overrides':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride
            >,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deepThreatInspection: pulumi.decodeInput(
        map['deepThreatInspection'],
        pulumi.decodeString,
      ),
      overrides: pulumi.decodeInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride
              .fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
