import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of storage assigned to a server. Allowed values are Premium_LRS, PremiumV2_LRS, or UltraSSD_LRS. If not specified, it defaults to Premium_LRS.
enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  premiumLRS("Premium_LRS"),
  premiumV2LRS("PremiumV2_LRS"),
  ultraSSDLRS("UltraSSD_LRS");

  static StorageType fromValue(String value) => switch (value) {
    "Premium_LRS" => .premiumLRS,
    "PremiumV2_LRS" => .premiumV2LRS,
    "UltraSSD_LRS" => .ultraSSDLRS,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
