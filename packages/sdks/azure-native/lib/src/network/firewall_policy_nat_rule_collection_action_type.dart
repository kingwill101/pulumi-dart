import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum FirewallPolicyNatRuleCollectionActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDNAT("DNAT");

  static FirewallPolicyNatRuleCollectionActionType fromValue(String value) =>
      switch (value) {
        "DNAT" => .valueDNAT,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyNatRuleCollectionActionType value: $value',
        ),
      };
}
