import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies network collocation
enum ResourcePolicyGroupPlacementPolicyCollocationComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  collocated("COLLOCATED"),
  unspecifiedCollocation("UNSPECIFIED_COLLOCATION");

  static ResourcePolicyGroupPlacementPolicyCollocationComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "COLLOCATED" => .collocated,
    "UNSPECIFIED_COLLOCATION" => .unspecifiedCollocation,
    _ => throw ArgumentError(
      'Unknown ResourcePolicyGroupPlacementPolicyCollocationComputeV1 value: $value',
    ),
  };
}
