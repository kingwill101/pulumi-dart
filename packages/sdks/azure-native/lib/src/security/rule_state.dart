import 'package:pulumi/pulumi.dart' as pulumi;

/// Possible states of the rule
enum RuleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled"),
  expired("Expired");

  static RuleState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    "Expired" => .expired,
    _ => throw ArgumentError('Unknown RuleState value: $value'),
  };
}
