import 'package:pulumi/pulumi.dart' as pulumi;

/// The secondary type of the database if it is a secondary.  Valid values are Geo, Named and Standby.
enum SecondaryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeo("Geo"),
  valueNamed("Named"),
  valueStandby("Standby");

  static SecondaryType fromValue(String value) => switch (value) {
    "Geo" => .valueGeo,
    "Named" => .valueNamed,
    "Standby" => .valueStandby,
    _ => throw ArgumentError('Unknown SecondaryType value: $value'),
  };
}
