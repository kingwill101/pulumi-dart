import 'package:pulumi/pulumi.dart' as pulumi;

/// the operator that is used to compare the metric data and the threshold.
enum ComparisonOperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueNotEquals("NotEquals"),
  valueGreaterThan("GreaterThan"),
  valueGreaterThanOrEqual("GreaterThanOrEqual"),
  valueLessThan("LessThan"),
  valueLessThanOrEqual("LessThanOrEqual");

  static ComparisonOperationType fromValue(String value) => switch (value) {
    "Equals" => .valueEquals,
    "NotEquals" => .valueNotEquals,
    "GreaterThan" => .valueGreaterThan,
    "GreaterThanOrEqual" => .valueGreaterThanOrEqual,
    "LessThan" => .valueLessThan,
    "LessThanOrEqual" => .valueLessThanOrEqual,
    _ => throw ArgumentError('Unknown ComparisonOperationType value: $value'),
  };
}
