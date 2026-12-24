import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of a public IP address SKU.
enum PublicIPAddressSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegional("Regional"),
  valueGlobal("Global");

  static PublicIPAddressSkuTier fromValue(String value) => switch (value) {
    "Regional" => .valueRegional,
    "Global" => .valueGlobal,
    _ => throw ArgumentError('Unknown PublicIPAddressSkuTier value: $value'),
  };
}
