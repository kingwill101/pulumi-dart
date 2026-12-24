import 'package:pulumi/pulumi.dart' as pulumi;

enum AvailabilityZoneRebalancing(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eNABLED("ENABLED"),
  dISABLED("DISABLED");

  static AvailabilityZoneRebalancing fromValue(String value) => switch (value) {
    "ENABLED" => .eNABLED,
    "DISABLED" => .dISABLED,
    _ => throw ArgumentError(
      'Unknown AvailabilityZoneRebalancing value: $value',
    ),
  };
}
