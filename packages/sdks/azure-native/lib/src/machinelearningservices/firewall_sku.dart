import 'package:pulumi/pulumi.dart' as pulumi;

/// Firewall Sku used for FQDN Rules
enum FirewallSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  basic("Basic");

  static FirewallSku fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown FirewallSku value: $value'),
  };
}
