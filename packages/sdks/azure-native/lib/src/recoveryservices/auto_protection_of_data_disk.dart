import 'package:pulumi/pulumi.dart' as pulumi;

/// A value indicating whether the disk auto protection is enabled.
enum AutoProtectionOfDataDisk(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static AutoProtectionOfDataDisk fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown AutoProtectionOfDataDisk value: $value'),
  };
}
