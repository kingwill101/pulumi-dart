// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation({
  /// Action that changes the rule group from `DROP` to `ALERT`.
  required final pulumi.Input<String> action,

  /// Set of destination IPv4 or IPv6 CIDR blocks that are exempt from the policy-level check.
  required final pulumi.Input<List<String>> bypassDestinationValidationIpRanges,

  /// Action taken when the recorded DNS resolution has expired from the resolved IP cache but traffic continues.
  required final pulumi.Input<String> dnsExpiryExceptionPolicy,

  /// ID of the Route 53 Resolver DNS Firewall rule group used for validation.
  required final pulumi.Input<String> dnsFirewallRuleGroupId,

  /// Set of client source IPv4 or IPv6 CIDR blocks whose connections are subject to the policy-level validation check.
  required final pulumi.Input<List<String>> sourceIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'bypassDestinationValidationIpRanges':
          bypassDestinationValidationIpRanges,
      'dnsExpiryExceptionPolicy': dnsExpiryExceptionPolicy,
      'dnsFirewallRuleGroupId': dnsFirewallRuleGroupId,
      'sourceIpRanges': sourceIpRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      bypassDestinationValidationIpRanges: pulumi.decodeInput(
        map['bypassDestinationValidationIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsExpiryExceptionPolicy: pulumi.decodeInput(
        map['dnsExpiryExceptionPolicy'],
        pulumi.decodeString,
      ),
      dnsFirewallRuleGroupId: pulumi.decodeInput(
        map['dnsFirewallRuleGroupId'],
        pulumi.decodeString,
      ),
      sourceIpRanges: pulumi.decodeInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
