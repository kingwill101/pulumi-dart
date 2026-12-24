import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the rule is enabled.
enum ReplicationRuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static ReplicationRuleStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown ReplicationRuleStatus value: $value'),
  };
}
