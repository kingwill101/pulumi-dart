import 'package:pulumi/pulumi.dart' as pulumi;

/// Aggregation type. Relevant and required only for rules of the kind LogAlert.
enum TimeAggregation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCount("Count"),
  valueAverage("Average"),
  valueMinimum("Minimum"),
  valueMaximum("Maximum"),
  valueTotal("Total");

  static TimeAggregation fromValue(String value) => switch (value) {
    "Count" => .valueCount,
    "Average" => .valueAverage,
    "Minimum" => .valueMinimum,
    "Maximum" => .valueMaximum,
    "Total" => .valueTotal,
    _ => throw ArgumentError('Unknown TimeAggregation value: $value'),
  };
}
