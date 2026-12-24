import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the MoveType.
enum MoveType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegionToRegion("RegionToRegion"),
  valueRegionToZone("RegionToZone");

  static MoveType fromValue(String value) => switch (value) {
    "RegionToRegion" => .valueRegionToRegion,
    "RegionToZone" => .valueRegionToZone,
    _ => throw ArgumentError('Unknown MoveType value: $value'),
  };
}
