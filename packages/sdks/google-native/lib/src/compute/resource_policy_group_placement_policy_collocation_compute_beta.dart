import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies network collocation
enum ResourcePolicyGroupPlacementPolicyCollocationComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  collocated("COLLOCATED"),
  unspecifiedCollocation("UNSPECIFIED_COLLOCATION");

  static ResourcePolicyGroupPlacementPolicyCollocationComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "COLLOCATED" => .collocated,
    "UNSPECIFIED_COLLOCATION" => .unspecifiedCollocation,
    _ => throw ArgumentError(
      'Unknown ResourcePolicyGroupPlacementPolicyCollocationComputeBeta value: $value',
    ),
  };
}
