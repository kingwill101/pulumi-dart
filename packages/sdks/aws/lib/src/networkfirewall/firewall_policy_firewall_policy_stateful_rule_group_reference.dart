// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'firewall_policy_firewall_policy_stateful_rule_group_reference_override.dart';

class FirewallPolicyFirewallPolicyStatefulRuleGroupReference {
  /// Whether to enable deep threat inspection, which allows AWS to analyze service logs of network traffic processed by these rule groups to identify threat indicators across customers. AWS will use these threat indicators to improve the active threat defense managed rule groups and protect the security of AWS customers and services. This only applies to active threat defense maanaged rule groups.
  ///
  /// For details, refer to [AWS active threat defense for AWS Network Firewall](https://docs.aws.amazon.com/network-firewall/latest/developerguide/aws-managed-rule-groups-atd.html) in the AWS Network Firewall Developer Guide.
  final pulumi.Input<String?>? deepThreatInspection;
  /// Configuration block for override values. See `override` Block below for details.
  final pulumi.Input<FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride?>? override;
  /// Integer setting that indicates the order in which to apply the stateful rule groups in a single policy. This argument must be specified if the policy has a `statefulEngineOptions` block with a `ruleOrder` value of `STRICT_ORDER`. AWS Network Firewall applies each stateful rule group to a packet starting with the group that has the lowest priority setting.
  final pulumi.Input<int?>? priority;
  /// ARN of the stateful rule group.
  final pulumi.Input<String> resourceArn;

  /// Creates a new [FirewallPolicyFirewallPolicyStatefulRuleGroupReference].
  /// [deepThreatInspection] Whether to enable deep threat inspection, which allows AWS to analyze service logs of network traffic processed by these rule groups to identify threat indicators across customers. AWS will use these threat indicators to improve the active threat defense managed rule groups and protect the security of AWS customers and services. This only applies to active threat defense maanaged rule groups.
  /// [override] Configuration block for override values. See `override` Block below for details.
  /// [priority] Integer setting that indicates the order in which to apply the stateful rule groups in a single policy. This argument must be specified if the policy has a `statefulEngineOptions` block with a `ruleOrder` value of `STRICT_ORDER`. AWS Network Firewall applies each stateful rule group to a packet starting with the group that has the lowest priority setting.
  /// [resourceArn] ARN of the stateful rule group.
  const FirewallPolicyFirewallPolicyStatefulRuleGroupReference({
    this.deepThreatInspection,
    this.override,
    this.priority,
    required this.resourceArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deepThreatInspection': ?deepThreatInspection,
      'override': ?pulumi.Input.mapOptionalInputValue<FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride, Map<String, dynamic>>(override, (value) => value.toMap()),
      'priority': ?priority,
      'resourceArn': resourceArn,
    };
  }

  factory FirewallPolicyFirewallPolicyStatefulRuleGroupReference.fromMap(Map<String, dynamic> map) {
    return FirewallPolicyFirewallPolicyStatefulRuleGroupReference(
      deepThreatInspection: (() { final guardedValue = map['deepThreatInspection']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      override: (() { final guardedValue = map['override']; if (guardedValue == null) return null; return pulumi.Input.fromValue(FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      priority: (() { final guardedValue = map['priority']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      resourceArn: pulumi.Input.fromValue(map['resourceArn'] as String),
    );
  }
}
