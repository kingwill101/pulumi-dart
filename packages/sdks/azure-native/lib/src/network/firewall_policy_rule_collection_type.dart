import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the rule collection.
enum FirewallPolicyRuleCollectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirewallPolicyNatRuleCollection("FirewallPolicyNatRuleCollection"),
  valueFirewallPolicyFilterRuleCollection("FirewallPolicyFilterRuleCollection");

  static FirewallPolicyRuleCollectionType fromValue(String value) =>
      switch (value) {
        "FirewallPolicyNatRuleCollection" =>
          .valueFirewallPolicyNatRuleCollection,
        "FirewallPolicyFilterRuleCollection" =>
          .valueFirewallPolicyFilterRuleCollection,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleCollectionType value: $value',
        ),
      };
}
