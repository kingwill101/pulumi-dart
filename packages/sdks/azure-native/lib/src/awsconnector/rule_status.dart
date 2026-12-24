import 'package:pulumi/pulumi.dart' as pulumi;

/// If ``Enabled``, the rule is currently being applied. If ``Disabled``, the rule is not currently being applied.
enum RuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static RuleStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown RuleStatus value: $value'),
  };
}
