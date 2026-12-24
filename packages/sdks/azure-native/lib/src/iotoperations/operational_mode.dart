import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk persistence mode.
enum OperationalMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static OperationalMode fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown OperationalMode value: $value'),
  };
}
