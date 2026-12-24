import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of aggregation to apply to the metric
enum MetricAggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  average("Average"),
  count("Count"),
  minimum("Minimum"),
  maximum("Maximum"),
  total("Total");

  static MetricAggregationType fromValue(String value) => switch (value) {
    "None" => .none,
    "Average" => .average,
    "Count" => .count,
    "Minimum" => .minimum,
    "Maximum" => .maximum,
    "Total" => .total,
    _ => throw ArgumentError('Unknown MetricAggregationType value: $value'),
  };
}
