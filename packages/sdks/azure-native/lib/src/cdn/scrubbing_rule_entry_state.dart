import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the state of a log scrubbing rule. Default value is enabled.
enum ScrubbingRuleEntryState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ScrubbingRuleEntryState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ScrubbingRuleEntryState value: $value'),
  };
}
