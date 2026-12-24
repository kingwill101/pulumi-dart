import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines secondary layer of software-based encryption enablement.
enum DoubleEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DoubleEncryption fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DoubleEncryption value: $value'),
  };
}
