import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the availability zone the pool's primary replica is pinned to.
enum AvailabilityZoneType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoPreference("NoPreference"),
  value1("1"),
  value2("2"),
  value3("3");

  static AvailabilityZoneType fromValue(String value) => switch (value) {
    "NoPreference" => .valueNoPreference,
    "1" => .value1,
    "2" => .value2,
    "3" => .value3,
    _ => throw ArgumentError('Unknown AvailabilityZoneType value: $value'),
  };
}
