import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies instances to hosts placement relationship
enum ResourcePolicyGroupPlacementPolicyStyle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  compact("COMPACT"),
  fullySpread("FULLY_SPREAD"),
  unspecifiedPlacementType("UNSPECIFIED_PLACEMENT_TYPE");

  static ResourcePolicyGroupPlacementPolicyStyle fromValue(String value) =>
      switch (value) {
        "COMPACT" => .compact,
        "FULLY_SPREAD" => .fullySpread,
        "UNSPECIFIED_PLACEMENT_TYPE" => .unspecifiedPlacementType,
        _ => throw ArgumentError(
          'Unknown ResourcePolicyGroupPlacementPolicyStyle value: $value',
        ),
      };
}
