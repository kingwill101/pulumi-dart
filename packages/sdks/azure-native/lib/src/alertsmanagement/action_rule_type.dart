import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates type of action rule
enum ActionRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSuppression("Suppression"),
  valueActionGroup("ActionGroup"),
  valueDiagnostics("Diagnostics");

  static ActionRuleType fromValue(String value) => switch (value) {
    "Suppression" => .valueSuppression,
    "ActionGroup" => .valueActionGroup,
    "Diagnostics" => .valueDiagnostics,
    _ => throw ArgumentError('Unknown ActionRuleType value: $value'),
  };
}
