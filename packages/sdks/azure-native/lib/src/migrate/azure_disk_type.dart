import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Disk Type
enum AzureDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  standard("Standard"),
  standardSSD("StandardSSD"),
  premium("Premium"),
  standardOrPremium("StandardOrPremium"),
  ultra("Ultra"),
  premiumV2("PremiumV2");

  static AzureDiskType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Standard" => .standard,
    "StandardSSD" => .standardSSD,
    "Premium" => .premium,
    "StandardOrPremium" => .standardOrPremium,
    "Ultra" => .ultra,
    "PremiumV2" => .premiumV2,
    _ => throw ArgumentError('Unknown AzureDiskType value: $value'),
  };
}
