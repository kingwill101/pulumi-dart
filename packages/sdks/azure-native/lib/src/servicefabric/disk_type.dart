import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed data disk type. Specifies the storage account type for the managed disk
enum DiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardLRS("Standard_LRS"),
  valueStandardSSDLRS("StandardSSD_LRS"),
  valuePremiumLRS("Premium_LRS");

  static DiskType fromValue(String value) => switch (value) {
    "Standard_LRS" => .valueStandardLRS,
    "StandardSSD_LRS" => .valueStandardSSDLRS,
    "Premium_LRS" => .valuePremiumLRS,
    _ => throw ArgumentError('Unknown DiskType value: $value'),
  };
}
