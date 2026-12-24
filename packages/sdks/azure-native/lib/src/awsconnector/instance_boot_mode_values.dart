import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceBootModeValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  legacyBios("legacy-bios"),
  uefi("uefi");

  static InstanceBootModeValues fromValue(String value) => switch (value) {
    "legacy-bios" => .legacyBios,
    "uefi" => .uefi,
    _ => throw ArgumentError('Unknown InstanceBootModeValues value: $value'),
  };
}
