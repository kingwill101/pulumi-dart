import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU tier
enum AzureSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static AzureSkuTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown AzureSkuTier value: $value'),
  };
}
