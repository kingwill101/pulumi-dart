import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the storage account type for the managed disk. NOTE: UltraSSD_LRS can
/// only be used with data disks, it cannot be used with OS Disk.
enum StorageAccountTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  premiumLRS("Premium_LRS"),
  standardSSDLRS("StandardSSD_LRS"),
  ultraSSDLRS("UltraSSD_LRS"),
  premiumZRS("Premium_ZRS"),
  standardSSDZRS("StandardSSD_ZRS"),
  premiumV2LRS("PremiumV2_LRS");

  static StorageAccountTypes fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Premium_LRS" => .premiumLRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    "UltraSSD_LRS" => .ultraSSDLRS,
    "Premium_ZRS" => .premiumZRS,
    "StandardSSD_ZRS" => .standardSSDZRS,
    "PremiumV2_LRS" => .premiumV2LRS,
    _ => throw ArgumentError('Unknown StorageAccountTypes value: $value'),
  };
}
