import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify public IP sku tier
enum PublicIPAddressSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regional("Regional"),
  global("Global");

  static PublicIPAddressSkuTier fromValue(String value) => switch (value) {
    "Regional" => .regional,
    "Global" => .global,
    _ => throw ArgumentError('Unknown PublicIPAddressSkuTier value: $value'),
  };
}
