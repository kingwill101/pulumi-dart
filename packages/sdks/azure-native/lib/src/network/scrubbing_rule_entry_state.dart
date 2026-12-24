import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the state of log scrubbing rule. Default value is Enabled.
enum ScrubbingRuleEntryState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ScrubbingRuleEntryState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ScrubbingRuleEntryState value: $value'),
  };
}
