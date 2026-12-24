import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum BootModeValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  legacyBios("legacy-bios"),
  uefi("uefi"),
  uefiPreferred("uefi-preferred");

  static BootModeValues fromValue(String value) => switch (value) {
    "legacy-bios" => .legacyBios,
    "uefi" => .uefi,
    "uefi-preferred" => .uefiPreferred,
    _ => throw ArgumentError('Unknown BootModeValues value: $value'),
  };
}
