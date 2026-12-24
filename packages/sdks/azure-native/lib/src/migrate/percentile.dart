import 'package:pulumi/pulumi.dart' as pulumi;

/// Percentile of the utilization data values to be considered while assessing
/// machines.
enum Percentile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  percentile50("Percentile50"),
  percentile90("Percentile90"),
  percentile95("Percentile95"),
  percentile99("Percentile99"),
  percentileUnknown("PercentileUnknown");

  static Percentile fromValue(String value) => switch (value) {
    "Percentile50" => .percentile50,
    "Percentile90" => .percentile90,
    "Percentile95" => .percentile95,
    "Percentile99" => .percentile99,
    "PercentileUnknown" => .percentileUnknown,
    _ => throw ArgumentError('Unknown Percentile value: $value'),
  };
}
