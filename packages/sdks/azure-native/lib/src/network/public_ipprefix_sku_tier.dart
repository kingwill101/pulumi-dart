import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of a public IP prefix SKU.
enum PublicIPPrefixSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegional("Regional"),
  valueGlobal("Global");

  static PublicIPPrefixSkuTier fromValue(String value) => switch (value) {
    "Regional" => .valueRegional,
    "Global" => .valueGlobal,
    _ => throw ArgumentError('Unknown PublicIPPrefixSkuTier value: $value'),
  };
}
