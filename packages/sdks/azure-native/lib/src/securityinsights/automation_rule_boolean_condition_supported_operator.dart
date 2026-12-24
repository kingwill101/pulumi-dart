import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a boolean condition operator.
enum AutomationRuleBooleanConditionSupportedOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueAnd("And"),
  valueOr("Or");

  static AutomationRuleBooleanConditionSupportedOperator fromValue(
    String value,
  ) => switch (value) {
    "And" => .valueAnd,
    "Or" => .valueOr,
    _ => throw ArgumentError(
      'Unknown AutomationRuleBooleanConditionSupportedOperator value: $value',
    ),
  };
}
