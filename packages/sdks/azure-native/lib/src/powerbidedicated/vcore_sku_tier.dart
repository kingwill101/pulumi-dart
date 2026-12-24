import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the Azure pricing tier to which the SKU applies.
enum VCoreSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoScale("AutoScale");

  static VCoreSkuTier fromValue(String value) => switch (value) {
    "AutoScale" => .autoScale,
    _ => throw ArgumentError('Unknown VCoreSkuTier value: $value'),
  };
}
