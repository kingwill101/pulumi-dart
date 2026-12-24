import 'package:pulumi/pulumi.dart' as pulumi;

/// Firmware type
enum FirmwareType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBios("bios"),
  valueEfi("efi");

  static FirmwareType fromValue(String value) => switch (value) {
    "bios" => .valueBios,
    "efi" => .valueEfi,
    _ => throw ArgumentError('Unknown FirmwareType value: $value'),
  };
}
