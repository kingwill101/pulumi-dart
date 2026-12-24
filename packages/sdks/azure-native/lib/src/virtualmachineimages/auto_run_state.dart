import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabling this field will trigger an automatic build on image template creation or update.
enum AutoRunState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoRunEnabled("Enabled"),
  autoRunDisabled("Disabled");

  static AutoRunState fromValue(String value) => switch (value) {
    "Enabled" => .autoRunEnabled,
    "Disabled" => .autoRunDisabled,
    _ => throw ArgumentError('Unknown AutoRunState value: $value'),
  };
}
