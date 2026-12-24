import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of the community's Azure Firewall (Basic, Standard, Premium). Standard is the default
enum FirewallSKU(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  standard("Standard"),
  premium("Premium");

  static FirewallSKU fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Standard" => .standard,
    "Premium" => .premium,
    _ => throw ArgumentError('Unknown FirewallSKU value: $value'),
  };
}
