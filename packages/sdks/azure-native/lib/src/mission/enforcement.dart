import 'package:pulumi/pulumi.dart' as pulumi;

/// Initiative enforcement (Enabled or Disabled).
enum Enforcement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static Enforcement fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown Enforcement value: $value'),
  };
}
