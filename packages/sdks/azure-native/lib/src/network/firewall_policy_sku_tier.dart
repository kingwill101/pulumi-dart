import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of Firewall Policy.
enum FirewallPolicySkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueBasic("Basic");

  static FirewallPolicySkuTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Basic" => .valueBasic,
    _ => throw ArgumentError('Unknown FirewallPolicySkuTier value: $value'),
  };
}
