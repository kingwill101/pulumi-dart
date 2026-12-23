// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_firewall_policy_firewall_policy_stateful_rule_group_reference_override.dart';

class GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference {
  /// Whether deep threat inspection is enabled for active threat defense managed rule groups.
  final pulumi.Input<String> deepThreatInspection;
  /// Override values applied to the rule group. See `override` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride>> overrides;
  /// Integer setting that indicates the order in which the stateless rule groups are run in a single policy.
  final pulumi.Input<int> priority;
  /// ARN of the stateless rule group.
  final pulumi.Input<String> resourceArn;

  /// Creates a new [GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference].
  /// [deepThreatInspection] Whether deep threat inspection is enabled for active threat defense managed rule groups.
  /// [overrides] Override values applied to the rule group. See `override` Block below.
  /// [priority] Integer setting that indicates the order in which the stateless rule groups are run in a single policy.
  /// [resourceArn] ARN of the stateless rule group.
  const GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference({
    required this.deepThreatInspection,
    required this.overrides,
    required this.priority,
    required this.resourceArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deepThreatInspection': deepThreatInspection,
      'overrides': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride>, List<Map<String, dynamic>>>(overrides, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride, Map<String, dynamic>>(value, (value) => value.toMap())),
      'priority': priority,
      'resourceArn': resourceArn,
    };
  }

  factory GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference(
      deepThreatInspection: pulumi.Input.fromValue(map['deepThreatInspection'] as String),
      overrides: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride>(map['overrides']!, (value) => GetFirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride.fromMap((value as Map).cast<String, dynamic>()))),
      priority: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['priority'])),
      resourceArn: pulumi.Input.fromValue(map['resourceArn'] as String),
    );
  }
}
