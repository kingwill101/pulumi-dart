// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation {
  /// Action that changes the rule group from `DROP` to `ALERT`.
  final pulumi.Input<String> action;
  /// Set of destination IPv4 or IPv6 CIDR blocks that are exempt from the policy-level check.
  final pulumi.Input<List<String>> bypassDestinationValidationIpRanges;
  /// Action taken when the recorded DNS resolution has expired from the resolved IP cache but traffic continues.
  final pulumi.Input<String> dnsExpiryExceptionPolicy;
  /// ID of the Route 53 Resolver DNS Firewall rule group used for validation.
  final pulumi.Input<String> dnsFirewallRuleGroupId;
  /// Set of client source IPv4 or IPv6 CIDR blocks whose connections are subject to the policy-level validation check.
  final pulumi.Input<List<String>> sourceIpRanges;

  /// Creates a new [GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation].
  /// [action] Action that changes the rule group from `DROP` to `ALERT`.
  /// [bypassDestinationValidationIpRanges] Set of destination IPv4 or IPv6 CIDR blocks that are exempt from the policy-level check.
  /// [dnsExpiryExceptionPolicy] Action taken when the recorded DNS resolution has expired from the resolved IP cache but traffic continues.
  /// [dnsFirewallRuleGroupId] ID of the Route 53 Resolver DNS Firewall rule group used for validation.
  /// [sourceIpRanges] Set of client source IPv4 or IPv6 CIDR blocks whose connections are subject to the policy-level validation check.
  const GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation({
    required this.action,
    required this.bypassDestinationValidationIpRanges,
    required this.dnsExpiryExceptionPolicy,
    required this.dnsFirewallRuleGroupId,
    required this.sourceIpRanges,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'bypassDestinationValidationIpRanges': bypassDestinationValidationIpRanges,
      'dnsExpiryExceptionPolicy': dnsExpiryExceptionPolicy,
      'dnsFirewallRuleGroupId': dnsFirewallRuleGroupId,
      'sourceIpRanges': sourceIpRanges,
    };
  }

  factory GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation(
      action: pulumi.Input.fromValue(map['action'] as String),
      bypassDestinationValidationIpRanges: pulumi.Input.fromValue((map['bypassDestinationValidationIpRanges'] as List).cast<String>()),
      dnsExpiryExceptionPolicy: pulumi.Input.fromValue(map['dnsExpiryExceptionPolicy'] as String),
      dnsFirewallRuleGroupId: pulumi.Input.fromValue(map['dnsFirewallRuleGroupId'] as String),
      sourceIpRanges: pulumi.Input.fromValue((map['sourceIpRanges'] as List).cast<String>()),
    );
  }
}
