import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of spatial aggregation.
enum SpatialAggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  average("Average"),
  min("Min"),
  max("Max"),
  sum("Sum"),
  count("Count");

  static SpatialAggregationType fromValue(String value) => switch (value) {
    "Average" => .average,
    "Min" => .min,
    "Max" => .max,
    "Sum" => .sum,
    "Count" => .count,
    _ => throw ArgumentError('Unknown SpatialAggregationType value: $value'),
  };
}
