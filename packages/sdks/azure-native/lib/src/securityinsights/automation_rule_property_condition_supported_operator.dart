import 'package:pulumi/pulumi.dart' as pulumi;

enum AutomationRulePropertyConditionSupportedOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueNotEquals("NotEquals"),
  valueContains("Contains"),
  valueNotContains("NotContains"),
  valueStartsWith("StartsWith"),
  valueNotStartsWith("NotStartsWith"),
  valueEndsWith("EndsWith"),
  valueNotEndsWith("NotEndsWith");

  static AutomationRulePropertyConditionSupportedOperator fromValue(
    String value,
  ) => switch (value) {
    "Equals" => .valueEquals,
    "NotEquals" => .valueNotEquals,
    "Contains" => .valueContains,
    "NotContains" => .valueNotContains,
    "StartsWith" => .valueStartsWith,
    "NotStartsWith" => .valueNotStartsWith,
    "EndsWith" => .valueEndsWith,
    "NotEndsWith" => .valueNotEndsWith,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyConditionSupportedOperator value: $value',
    ),
  };
}
