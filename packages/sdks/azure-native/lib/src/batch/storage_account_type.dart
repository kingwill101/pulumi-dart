import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage account type for use in creating data disks or OS disk.
enum StorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  premiumLRS("Premium_LRS"),
  standardSSDLRS("StandardSSD_LRS");

  static StorageAccountType fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Premium_LRS" => .premiumLRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    _ => throw ArgumentError('Unknown StorageAccountType value: $value'),
  };
}
