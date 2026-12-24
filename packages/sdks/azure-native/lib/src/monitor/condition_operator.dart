import 'package:pulumi/pulumi.dart' as pulumi;

/// The criteria operator. Relevant and required only for rules of the kind LogAlert.
enum ConditionOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueGreaterThan("GreaterThan"),
  valueGreaterThanOrEqual("GreaterThanOrEqual"),
  valueLessThan("LessThan"),
  valueLessThanOrEqual("LessThanOrEqual"),
  valueGreaterOrLessThan("GreaterOrLessThan");

  static ConditionOperator fromValue(String value) => switch (value) {
    "Equals" => .valueEquals,
    "GreaterThan" => .valueGreaterThan,
    "GreaterThanOrEqual" => .valueGreaterThanOrEqual,
    "LessThan" => .valueLessThan,
    "LessThanOrEqual" => .valueLessThanOrEqual,
    "GreaterOrLessThan" => .valueGreaterOrLessThan,
    _ => throw ArgumentError('Unknown ConditionOperator value: $value'),
  };
}
