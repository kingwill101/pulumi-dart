import 'package:pulumi/pulumi.dart' as pulumi;

/// The alert rule state.
enum AlertRuleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AlertRuleState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AlertRuleState value: $value'),
  };
}
