import 'package:pulumi/pulumi.dart' as pulumi;

/// The discriminator for the Drill object hierarchy.
enum DrillType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zonal("Zonal"),
  regional("Regional");

  static DrillType fromValue(String value) => switch (value) {
    "Zonal" => .zonal,
    "Regional" => .regional,
    _ => throw ArgumentError('Unknown DrillType value: $value'),
  };
}
