import 'package:pulumi/pulumi.dart' as pulumi;

/// The setting to enable usage of premium data disks.
/// When its value is 'Enabled', creation of standard or premium data disks is allowed.
/// When its value is 'Disabled', only creation of standard data disks is allowed.
enum PremiumDataDisk(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static PremiumDataDisk fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown PremiumDataDisk value: $value'),
  };
}
