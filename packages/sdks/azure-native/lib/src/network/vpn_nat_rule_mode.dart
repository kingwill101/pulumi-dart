import 'package:pulumi/pulumi.dart' as pulumi;

/// The Source NAT direction of a VPN NAT.
enum VpnNatRuleMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEgressSnat("EgressSnat"),
  valueIngressSnat("IngressSnat");

  static VpnNatRuleMode fromValue(String value) => switch (value) {
    "EgressSnat" => .valueEgressSnat,
    "IngressSnat" => .valueIngressSnat,
    _ => throw ArgumentError('Unknown VpnNatRuleMode value: $value'),
  };
}
