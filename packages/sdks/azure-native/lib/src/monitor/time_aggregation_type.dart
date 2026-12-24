import 'package:pulumi/pulumi.dart' as pulumi;

/// time aggregation type. How the data that is collected should be combined over time. The default value is Average.
enum TimeAggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAverage("Average"),
  valueMinimum("Minimum"),
  valueMaximum("Maximum"),
  valueTotal("Total"),
  valueCount("Count"),
  valueLast("Last");

  static TimeAggregationType fromValue(String value) => switch (value) {
    "Average" => .valueAverage,
    "Minimum" => .valueMinimum,
    "Maximum" => .valueMaximum,
    "Total" => .valueTotal,
    "Count" => .valueCount,
    "Last" => .valueLast,
    _ => throw ArgumentError('Unknown TimeAggregationType value: $value'),
  };
}
