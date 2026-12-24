import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU tier.
enum AzureSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard");

  static AzureSkuTier fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown AzureSkuTier value: $value'),
  };
}
