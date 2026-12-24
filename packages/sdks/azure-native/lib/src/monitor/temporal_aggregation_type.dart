import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of temporal aggregation.
enum TemporalAggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  average("Average"),
  min("Min"),
  max("Max"),
  sum("Sum"),
  rate("Rate"),
  iRate("IRate"),
  delta("Delta"),
  iDelta("IDelta"),
  increase("Increase");

  static TemporalAggregationType fromValue(String value) => switch (value) {
    "Average" => .average,
    "Min" => .min,
    "Max" => .max,
    "Sum" => .sum,
    "Rate" => .rate,
    "IRate" => .iRate,
    "Delta" => .delta,
    "IDelta" => .iDelta,
    "Increase" => .increase,
    _ => throw ArgumentError('Unknown TemporalAggregationType value: $value'),
  };
}
