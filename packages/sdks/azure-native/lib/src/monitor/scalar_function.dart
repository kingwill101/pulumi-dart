import 'package:pulumi/pulumi.dart' as pulumi;

/// Scalar function applied for filtering.
enum ScalarFunction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  max("max"),
  min("min"),
  avg("avg"),
  sum("sum");

  static ScalarFunction fromValue(String value) => switch (value) {
    "max" => .max,
    "min" => .min,
    "avg" => .avg,
    "sum" => .sum,
    _ => throw ArgumentError('Unknown ScalarFunction value: $value'),
  };
}
