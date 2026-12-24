import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of placement. Can be "PickAll", "PickN" or "PickFixed". Default is PickAll.
enum PlacementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pickAll("PickAll"),
  pickFixed("PickFixed");

  static PlacementType fromValue(String value) => switch (value) {
    "PickAll" => .pickAll,
    "PickFixed" => .pickFixed,
    _ => throw ArgumentError('Unknown PlacementType value: $value'),
  };
}
