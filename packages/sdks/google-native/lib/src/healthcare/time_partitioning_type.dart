import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of partitioning.
enum TimePartitioningType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  partitionTypeUnspecified("PARTITION_TYPE_UNSPECIFIED"),
  hour("HOUR"),
  day("DAY"),
  month("MONTH"),
  year("YEAR");

  static TimePartitioningType fromValue(String value) => switch (value) {
    "PARTITION_TYPE_UNSPECIFIED" => .partitionTypeUnspecified,
    "HOUR" => .hour,
    "DAY" => .day,
    "MONTH" => .month,
    "YEAR" => .year,
    _ => throw ArgumentError('Unknown TimePartitioningType value: $value'),
  };
}
