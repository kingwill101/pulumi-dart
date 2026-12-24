import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of placement.
enum PlacementPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  compact("COMPACT");

  static PlacementPolicyType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "COMPACT" => .compact,
    _ => throw ArgumentError('Unknown PlacementPolicyType value: $value'),
  };
}
