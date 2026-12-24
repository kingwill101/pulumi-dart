import 'package:pulumi/pulumi.dart' as pulumi;

/// Metric to use when displaying costs.
enum MetricType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActualCost("ActualCost"),
  valueAmortizedCost("AmortizedCost"),
  valueAHUB("AHUB");

  static MetricType fromValue(String value) => switch (value) {
    "ActualCost" => .valueActualCost,
    "AmortizedCost" => .valueAmortizedCost,
    "AHUB" => .valueAHUB,
    _ => throw ArgumentError('Unknown MetricType value: $value'),
  };
}
