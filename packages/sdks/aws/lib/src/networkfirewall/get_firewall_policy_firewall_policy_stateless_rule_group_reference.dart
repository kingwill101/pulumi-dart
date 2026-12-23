// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference {
  /// Integer setting that indicates the order in which the stateless rule groups are run in a single policy.
  final pulumi.Input<int> priority;
  /// ARN of the stateless rule group.
  final pulumi.Input<String> resourceArn;

  /// Creates a new [GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference].
  /// [priority] Integer setting that indicates the order in which the stateless rule groups are run in a single policy.
  /// [resourceArn] ARN of the stateless rule group.
  const GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference({
    required this.priority,
    required this.resourceArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority': priority,
      'resourceArn': resourceArn,
    };
  }

  factory GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference(
      priority: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['priority'])),
      resourceArn: pulumi.Input.fromValue(map['resourceArn'] as String),
    );
  }
}
