import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of NAT rule for VPN NAT.
enum VpnNatRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStatic("Static"),
  valueDynamic("Dynamic");

  static VpnNatRuleType fromValue(String value) => switch (value) {
    "Static" => .valueStatic,
    "Dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown VpnNatRuleType value: $value'),
  };
}
