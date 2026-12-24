import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines Hardware level encryption (Only for disk)
enum HardwareEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static HardwareEncryption fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown HardwareEncryption value: $value'),
  };
}
