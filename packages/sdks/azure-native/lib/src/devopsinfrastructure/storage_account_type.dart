import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage Account type to be used for the data disk. If omitted, the default is "standard_lrs".
enum StorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  premiumLRS("Premium_LRS"),
  standardSSDLRS("StandardSSD_LRS"),
  premiumZRS("Premium_ZRS"),
  standardSSDZRS("StandardSSD_ZRS");

  static StorageAccountType fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Premium_LRS" => .premiumLRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    "Premium_ZRS" => .premiumZRS,
    "StandardSSD_ZRS" => .standardSSDZRS,
    _ => throw ArgumentError('Unknown StorageAccountType value: $value'),
  };
}
