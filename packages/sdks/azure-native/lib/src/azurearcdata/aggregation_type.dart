import 'package:pulumi/pulumi.dart' as pulumi;

/// The aggregation type to use for the numerical columns in the dataset.
enum AggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAverage("Average"),
  valueMinimum("Minimum"),
  valueMaximum("Maximum"),
  valueSum("Sum"),
  valueCount("Count");

  static AggregationType fromValue(String value) => switch (value) {
    "Average" => .valueAverage,
    "Minimum" => .valueMinimum,
    "Maximum" => .valueMaximum,
    "Sum" => .valueSum,
    "Count" => .valueCount,
    _ => throw ArgumentError('Unknown AggregationType value: $value'),
  };
}
