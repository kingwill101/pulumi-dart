import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Relation between source value and compare value
enum IntComparisonFilterValueComparison(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueComparisonUnspecified("VALUE_COMPARISON_UNSPECIFIED"),
  valueComparisonIfValueSmallerThan("VALUE_COMPARISON_IF_VALUE_SMALLER_THAN"),
  valueComparisonIfValueSmallerEqualThan(
    "VALUE_COMPARISON_IF_VALUE_SMALLER_EQUAL_THAN",
  ),
  valueComparisonIfValueLargerThan("VALUE_COMPARISON_IF_VALUE_LARGER_THAN"),
  valueComparisonIfValueLargerEqualThan(
    "VALUE_COMPARISON_IF_VALUE_LARGER_EQUAL_THAN",
  );

  static IntComparisonFilterValueComparison fromValue(String value) =>
      switch (value) {
        "VALUE_COMPARISON_UNSPECIFIED" => .valueComparisonUnspecified,
        "VALUE_COMPARISON_IF_VALUE_SMALLER_THAN" =>
          .valueComparisonIfValueSmallerThan,
        "VALUE_COMPARISON_IF_VALUE_SMALLER_EQUAL_THAN" =>
          .valueComparisonIfValueSmallerEqualThan,
        "VALUE_COMPARISON_IF_VALUE_LARGER_THAN" =>
          .valueComparisonIfValueLargerThan,
        "VALUE_COMPARISON_IF_VALUE_LARGER_EQUAL_THAN" =>
          .valueComparisonIfValueLargerEqualThan,
        _ => throw ArgumentError(
          'Unknown IntComparisonFilterValueComparison value: $value',
        ),
      };
}
