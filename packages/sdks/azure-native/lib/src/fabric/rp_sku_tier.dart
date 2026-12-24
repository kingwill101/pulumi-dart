import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the Azure pricing tier to which the SKU applies.
enum RpSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fabric("Fabric");

  static RpSkuTier fromValue(String value) => switch (value) {
    "Fabric" => .fabric,
    _ => throw ArgumentError('Unknown RpSkuTier value: $value'),
  };
}
