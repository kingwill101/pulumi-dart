import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
enum CustomRuleEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static CustomRuleEnabledState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown CustomRuleEnabledState value: $value'),
  };
}
