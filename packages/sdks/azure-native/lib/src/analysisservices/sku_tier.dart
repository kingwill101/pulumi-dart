import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the Azure pricing tier to which the SKU applies.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDevelopment("Development"),
  valueBasic("Basic"),
  valueStandard("Standard");

  static SkuTier fromValue(String value) => switch (value) {
    "Development" => .valueDevelopment,
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
