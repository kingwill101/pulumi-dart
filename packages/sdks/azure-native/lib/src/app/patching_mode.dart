import 'package:pulumi/pulumi.dart' as pulumi;

/// Patching mode for the container app. Null or default in this field will be interpreted as Automatic by RP. Automatic mode will automatically apply available patches. Manual mode will require the user to manually apply patches. Disabled mode will stop patch detection and auto patching.
enum PatchingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("Automatic"),
  valueManual("Manual"),
  valueDisabled("Disabled");

  static PatchingMode fromValue(String value) => switch (value) {
    "Automatic" => .valueAutomatic,
    "Manual" => .valueManual,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PatchingMode value: $value'),
  };
}
