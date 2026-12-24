import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU name. Required for account creation; optional for update. Note that in older versions, SKU name was called accountType.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardLRS("Standard_LRS"),
  valueStandardGRS("Standard_GRS"),
  valueStandardRAGRS("Standard_RAGRS"),
  valueStandardZRS("Standard_ZRS"),
  valuePremiumLRS("Premium_LRS"),
  valuePremiumZRS("Premium_ZRS"),
  valueStandardGZRS("Standard_GZRS"),
  valueStandardRAGZRS("Standard_RAGZRS"),
  valueStandardV2LRS("StandardV2_LRS"),
  valueStandardV2GRS("StandardV2_GRS"),
  valueStandardV2ZRS("StandardV2_ZRS"),
  valueStandardV2GZRS("StandardV2_GZRS"),
  valuePremiumV2LRS("PremiumV2_LRS"),
  valuePremiumV2ZRS("PremiumV2_ZRS");

  static SkuName fromValue(String value) => switch (value) {
    "Standard_LRS" => .valueStandardLRS,
    "Standard_GRS" => .valueStandardGRS,
    "Standard_RAGRS" => .valueStandardRAGRS,
    "Standard_ZRS" => .valueStandardZRS,
    "Premium_LRS" => .valuePremiumLRS,
    "Premium_ZRS" => .valuePremiumZRS,
    "Standard_GZRS" => .valueStandardGZRS,
    "Standard_RAGZRS" => .valueStandardRAGZRS,
    "StandardV2_LRS" => .valueStandardV2LRS,
    "StandardV2_GRS" => .valueStandardV2GRS,
    "StandardV2_ZRS" => .valueStandardV2ZRS,
    "StandardV2_GZRS" => .valueStandardV2GZRS,
    "PremiumV2_LRS" => .valuePremiumV2LRS,
    "PremiumV2_ZRS" => .valuePremiumV2ZRS,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
