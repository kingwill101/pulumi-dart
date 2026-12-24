import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum FirewallPolicyNatRuleActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDNAT("DNAT");

  static FirewallPolicyNatRuleActionType fromValue(String value) =>
      switch (value) {
        "DNAT" => .valueDNAT,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyNatRuleActionType value: $value',
        ),
      };
}
