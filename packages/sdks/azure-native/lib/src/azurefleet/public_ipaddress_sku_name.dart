import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify public IP sku name
enum PublicIPAddressSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  standard("Standard");

  static PublicIPAddressSkuName fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown PublicIPAddressSkuName value: $value'),
  };
}
