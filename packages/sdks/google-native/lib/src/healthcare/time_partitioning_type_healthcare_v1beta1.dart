import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of partitioning.
enum TimePartitioningTypeHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  partitionTypeUnspecified("PARTITION_TYPE_UNSPECIFIED"),
  hour("HOUR"),
  day("DAY"),
  month("MONTH"),
  year("YEAR");

  static TimePartitioningTypeHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "PARTITION_TYPE_UNSPECIFIED" => .partitionTypeUnspecified,
        "HOUR" => .hour,
        "DAY" => .day,
        "MONTH" => .month,
        "YEAR" => .year,
        _ => throw ArgumentError(
          'Unknown TimePartitioningTypeHealthcareV1beta1 value: $value',
        ),
      };
}
