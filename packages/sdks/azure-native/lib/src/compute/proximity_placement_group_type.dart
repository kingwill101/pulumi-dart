import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of the proximity placement group. Possible values are: **Standard** : Co-locate resources within an Azure region or Availability Zone. **Ultra** : For future use.
enum ProximityPlacementGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  ultra("Ultra");

  static ProximityPlacementGroupType fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Ultra" => .ultra,
    _ => throw ArgumentError(
      'Unknown ProximityPlacementGroupType value: $value',
    ),
  };
}
