import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule Condition Type.
enum FirewallPolicyRuleConditionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApplicationRuleCondition("ApplicationRuleCondition"),
  valueNetworkRuleCondition("NetworkRuleCondition"),
  valueNatRuleCondition("NatRuleCondition");

  static FirewallPolicyRuleConditionType fromValue(String value) =>
      switch (value) {
        "ApplicationRuleCondition" => .valueApplicationRuleCondition,
        "NetworkRuleCondition" => .valueNetworkRuleCondition,
        "NatRuleCondition" => .valueNatRuleCondition,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleConditionType value: $value',
        ),
      };
}
