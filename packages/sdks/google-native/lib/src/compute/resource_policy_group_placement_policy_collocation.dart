import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies network collocation
enum ResourcePolicyGroupPlacementPolicyCollocation(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  clustered("CLUSTERED"),
  collocated("COLLOCATED"),
  unspecifiedCollocation("UNSPECIFIED_COLLOCATION");

  static ResourcePolicyGroupPlacementPolicyCollocation fromValue(
    String value,
  ) => switch (value) {
    "CLUSTERED" => .clustered,
    "COLLOCATED" => .collocated,
    "UNSPECIFIED_COLLOCATION" => .unspecifiedCollocation,
    _ => throw ArgumentError(
      'Unknown ResourcePolicyGroupPlacementPolicyCollocation value: $value',
    ),
  };
}
