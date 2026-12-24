import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the disk sku name.
enum DiskSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  premiumLRS("Premium_LRS"),
  standardSSDLRS("StandardSSD_LRS"),
  ultraSSDLRS("UltraSSD_LRS"),
  premiumZRS("Premium_ZRS"),
  standardSSDZRS("StandardSSD_ZRS"),
  premiumV2LRS("PremiumV2_LRS");

  static DiskSkuName fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Premium_LRS" => .premiumLRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    "UltraSSD_LRS" => .ultraSSDLRS,
    "Premium_ZRS" => .premiumZRS,
    "StandardSSD_ZRS" => .standardSSDZRS,
    "PremiumV2_LRS" => .premiumV2LRS,
    _ => throw ArgumentError('Unknown DiskSkuName value: $value'),
  };
}
