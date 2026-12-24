import 'package:pulumi/pulumi.dart' as pulumi;

/// Target aggregate function.
enum TargetAggregationFunction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  sum("Sum"),
  max("Max"),
  min("Min"),
  mean("Mean");

  static TargetAggregationFunction fromValue(String value) => switch (value) {
    "None" => .none,
    "Sum" => .sum,
    "Max" => .max,
    "Min" => .min,
    "Mean" => .mean,
    _ => throw ArgumentError('Unknown TargetAggregationFunction value: $value'),
  };
}
