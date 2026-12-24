import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the given action rule is enabled or disabled
enum ActionRuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ActionRuleStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ActionRuleStatus value: $value'),
  };
}
