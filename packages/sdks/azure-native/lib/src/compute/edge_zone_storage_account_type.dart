import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the storage account type to be used to store the image. This property is not updatable.
enum EdgeZoneStorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  standardZRS("Standard_ZRS"),
  standardSSDLRS("StandardSSD_LRS"),
  premiumLRS("Premium_LRS");

  static EdgeZoneStorageAccountType fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Standard_ZRS" => .standardZRS,
    "StandardSSD_LRS" => .standardSSDLRS,
    "Premium_LRS" => .premiumLRS,
    _ => throw ArgumentError(
      'Unknown EdgeZoneStorageAccountType value: $value',
    ),
  };
}
