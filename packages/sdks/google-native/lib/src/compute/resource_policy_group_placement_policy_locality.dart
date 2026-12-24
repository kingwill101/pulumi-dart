import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies network locality
enum ResourcePolicyGroupPlacementPolicyLocality(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  bestEffort("BEST_EFFORT"),
  strict("STRICT"),
  unspecifiedLocality("UNSPECIFIED_LOCALITY");

  static ResourcePolicyGroupPlacementPolicyLocality fromValue(String value) =>
      switch (value) {
        "BEST_EFFORT" => .bestEffort,
        "STRICT" => .strict,
        "UNSPECIFIED_LOCALITY" => .unspecifiedLocality,
        _ => throw ArgumentError(
          'Unknown ResourcePolicyGroupPlacementPolicyLocality value: $value',
        ),
      };
}
