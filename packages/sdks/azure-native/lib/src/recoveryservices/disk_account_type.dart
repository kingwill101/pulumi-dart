import 'package:pulumi/pulumi.dart' as pulumi;

/// The disk type.
enum DiskAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardLRS("Standard_LRS"),
  valuePremiumLRS("Premium_LRS"),
  valueStandardSSDLRS("StandardSSD_LRS"),
  valuePremiumV2LRS("PremiumV2_LRS"),
  valueUltraSSDLRS("UltraSSD_LRS"),
  valueStandardSSDZRS("StandardSSD_ZRS"),
  valuePremiumZRS("Premium_ZRS");

  static DiskAccountType fromValue(String value) => switch (value) {
    "Standard_LRS" => .valueStandardLRS,
    "Premium_LRS" => .valuePremiumLRS,
    "StandardSSD_LRS" => .valueStandardSSDLRS,
    "PremiumV2_LRS" => .valuePremiumV2LRS,
    "UltraSSD_LRS" => .valueUltraSSDLRS,
    "StandardSSD_ZRS" => .valueStandardSSDZRS,
    "Premium_ZRS" => .valuePremiumZRS,
    _ => throw ArgumentError('Unknown DiskAccountType value: $value'),
  };
}
