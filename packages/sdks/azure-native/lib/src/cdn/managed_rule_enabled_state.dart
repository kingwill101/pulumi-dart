import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if the managed rule is in enabled or disabled state. Defaults to Disabled if not specified.
enum ManagedRuleEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static ManagedRuleEnabledState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown ManagedRuleEnabledState value: $value'),
  };
}
