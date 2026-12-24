import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the sampling type.
enum SamplingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  average("Average"),
  sum("Sum"),
  count("Count"),
  min("Min"),
  max("Max");

  static SamplingType fromValue(String value) => switch (value) {
    "Average" => .average,
    "Sum" => .sum,
    "Count" => .count,
    "Min" => .min,
    "Max" => .max,
    _ => throw ArgumentError('Unknown SamplingType value: $value'),
  };
}
