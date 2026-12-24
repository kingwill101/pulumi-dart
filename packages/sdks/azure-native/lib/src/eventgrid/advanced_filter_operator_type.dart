import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator type used for filtering, e.g., NumberIn, StringContains, BoolEquals and others.
enum AdvancedFilterOperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNumberIn("NumberIn"),
  valueNumberNotIn("NumberNotIn"),
  valueNumberLessThan("NumberLessThan"),
  valueNumberGreaterThan("NumberGreaterThan"),
  valueNumberLessThanOrEquals("NumberLessThanOrEquals"),
  valueNumberGreaterThanOrEquals("NumberGreaterThanOrEquals"),
  valueBoolEquals("BoolEquals"),
  valueStringIn("StringIn"),
  valueStringNotIn("StringNotIn"),
  valueStringBeginsWith("StringBeginsWith"),
  valueStringEndsWith("StringEndsWith"),
  valueStringContains("StringContains"),
  valueNumberInRange("NumberInRange"),
  valueNumberNotInRange("NumberNotInRange"),
  valueStringNotBeginsWith("StringNotBeginsWith"),
  valueStringNotEndsWith("StringNotEndsWith"),
  valueStringNotContains("StringNotContains"),
  valueIsNullOrUndefined("IsNullOrUndefined"),
  valueIsNotNull("IsNotNull");

  static AdvancedFilterOperatorType fromValue(String value) => switch (value) {
    "NumberIn" => .valueNumberIn,
    "NumberNotIn" => .valueNumberNotIn,
    "NumberLessThan" => .valueNumberLessThan,
    "NumberGreaterThan" => .valueNumberGreaterThan,
    "NumberLessThanOrEquals" => .valueNumberLessThanOrEquals,
    "NumberGreaterThanOrEquals" => .valueNumberGreaterThanOrEquals,
    "BoolEquals" => .valueBoolEquals,
    "StringIn" => .valueStringIn,
    "StringNotIn" => .valueStringNotIn,
    "StringBeginsWith" => .valueStringBeginsWith,
    "StringEndsWith" => .valueStringEndsWith,
    "StringContains" => .valueStringContains,
    "NumberInRange" => .valueNumberInRange,
    "NumberNotInRange" => .valueNumberNotInRange,
    "StringNotBeginsWith" => .valueStringNotBeginsWith,
    "StringNotEndsWith" => .valueStringNotEndsWith,
    "StringNotContains" => .valueStringNotContains,
    "IsNullOrUndefined" => .valueIsNullOrUndefined,
    "IsNotNull" => .valueIsNotNull,
    _ => throw ArgumentError(
      'Unknown AdvancedFilterOperatorType value: $value',
    ),
  };
}
