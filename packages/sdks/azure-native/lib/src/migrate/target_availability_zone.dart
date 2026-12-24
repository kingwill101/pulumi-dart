import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the target availability zone.
enum TargetAvailabilityZone(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value1("1"),
  value2("2"),
  value3("3"),
  valueNA("NA");

  static TargetAvailabilityZone fromValue(String value) => switch (value) {
    "1" => .value1,
    "2" => .value2,
    "3" => .value3,
    "NA" => .valueNA,
    _ => throw ArgumentError('Unknown TargetAvailabilityZone value: $value'),
  };
}
