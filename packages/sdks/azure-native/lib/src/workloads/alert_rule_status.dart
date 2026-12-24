import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the alert is in an enabled state.
enum AlertRuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static AlertRuleStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown AlertRuleStatus value: $value'),
  };
}
