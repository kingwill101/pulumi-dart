import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the managed rule. Defaults to Disabled if not specified.
enum ManagedRuleEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ManagedRuleEnabledState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown ManagedRuleEnabledState value: $value'),
  };
}
