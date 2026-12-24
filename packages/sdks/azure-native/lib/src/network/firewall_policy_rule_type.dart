import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the rule.
enum FirewallPolicyRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirewallPolicyNatRule("FirewallPolicyNatRule"),
  valueFirewallPolicyFilterRule("FirewallPolicyFilterRule");

  static FirewallPolicyRuleType fromValue(String value) => switch (value) {
    "FirewallPolicyNatRule" => .valueFirewallPolicyNatRule,
    "FirewallPolicyFilterRule" => .valueFirewallPolicyFilterRule,
    _ => throw ArgumentError('Unknown FirewallPolicyRuleType value: $value'),
  };
}
