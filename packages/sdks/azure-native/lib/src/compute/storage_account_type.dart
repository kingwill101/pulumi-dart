import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the storage account type to be used to store the image. This property is not updatable.
enum StorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  standardZRS("Standard_ZRS"),
  premiumLRS("Premium_LRS"),
  premiumV2LRS("PremiumV2_LRS");

  static StorageAccountType fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Standard_ZRS" => .standardZRS,
    "Premium_LRS" => .premiumLRS,
    "PremiumV2_LRS" => .premiumV2LRS,
    _ => throw ArgumentError('Unknown StorageAccountType value: $value'),
  };
}
