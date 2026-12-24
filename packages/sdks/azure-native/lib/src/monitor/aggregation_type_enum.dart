import 'package:pulumi/pulumi.dart' as pulumi;

/// the criteria time aggregation types.
enum AggregationTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAverage("Average"),
  valueCount("Count"),
  valueMinimum("Minimum"),
  valueMaximum("Maximum"),
  valueTotal("Total");

  static AggregationTypeEnum fromValue(String value) => switch (value) {
    "Average" => .valueAverage,
    "Count" => .valueCount,
    "Minimum" => .valueMinimum,
    "Maximum" => .valueMaximum,
    "Total" => .valueTotal,
    _ => throw ArgumentError('Unknown AggregationTypeEnum value: $value'),
  };
}
