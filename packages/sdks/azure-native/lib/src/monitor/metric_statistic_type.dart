import 'package:pulumi/pulumi.dart' as pulumi;

/// the metric statistic type. How the metrics from multiple instances are combined.
enum MetricStatisticType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAverage("Average"),
  valueMin("Min"),
  valueMax("Max"),
  valueSum("Sum"),
  valueCount("Count");

  static MetricStatisticType fromValue(String value) => switch (value) {
    "Average" => .valueAverage,
    "Min" => .valueMin,
    "Max" => .valueMax,
    "Sum" => .valueSum,
    "Count" => .valueCount,
    _ => throw ArgumentError('Unknown MetricStatisticType value: $value'),
  };
}
