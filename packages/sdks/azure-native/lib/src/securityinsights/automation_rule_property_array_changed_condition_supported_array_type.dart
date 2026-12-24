import 'package:pulumi/pulumi.dart' as pulumi;

enum AutomationRulePropertyArrayChangedConditionSupportedArrayType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueAlerts("Alerts"),
  valueLabels("Labels"),
  valueTactics("Tactics"),
  valueComments("Comments");

  static AutomationRulePropertyArrayChangedConditionSupportedArrayType
  fromValue(String value) => switch (value) {
    "Alerts" => .valueAlerts,
    "Labels" => .valueLabels,
    "Tactics" => .valueTactics,
    "Comments" => .valueComments,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyArrayChangedConditionSupportedArrayType value: $value',
    ),
  };
}
