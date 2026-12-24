import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the geo-secondary instance. Set 'Standby' if the instance is used as a DR option only.
enum SecondaryInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeo("Geo"),
  valueStandby("Standby");

  static SecondaryInstanceType fromValue(String value) => switch (value) {
    "Geo" => .valueGeo,
    "Standby" => .valueStandby,
    _ => throw ArgumentError('Unknown SecondaryInstanceType value: $value'),
  };
}
