import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku name
enum AzureDiskSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  premiumLRS("Premium_LRS"),
  standardLRS("Standard_LRS"),
  standardSSDLRS("StandardSSD_LRS"),
  ultraSSDLRS("UltraSSD_LRS"),
  premiumZRS("Premium_ZRS"),
  premiumV2LRS("PremiumV2_LRS"),
  standardSSDZRS("StandardSSD_ZRS");

  static AzureDiskSkuName fromValue(String value) => switch (value) {
    "Premium_LRS" => .premiumLRS,
    "Standard_LRS" => .standardLRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    "UltraSSD_LRS" => .ultraSSDLRS,
    "Premium_ZRS" => .premiumZRS,
    "PremiumV2_LRS" => .premiumV2LRS,
    "StandardSSD_ZRS" => .standardSSDZRS,
    _ => throw ArgumentError('Unknown AzureDiskSkuName value: $value'),
  };
}
