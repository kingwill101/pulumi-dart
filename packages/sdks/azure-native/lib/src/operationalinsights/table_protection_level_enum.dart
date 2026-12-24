import 'package:pulumi/pulumi.dart' as pulumi;

/// The protection level of the table. Determines the default data access isolation behavior.
enum TableProtectionLevelEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  general("General"),
  protected("Protected");

  static TableProtectionLevelEnum fromValue(String value) => switch (value) {
    "General" => .general,
    "Protected" => .protected,
    _ => throw ArgumentError('Unknown TableProtectionLevelEnum value: $value'),
  };
}
