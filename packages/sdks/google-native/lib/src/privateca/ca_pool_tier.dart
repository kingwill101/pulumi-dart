import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The Tier of this CaPool.
enum CaPoolTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  enterprise("ENTERPRISE"),
  devops("DEVOPS");

  static CaPoolTier fromValue(String value) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "ENTERPRISE" => .enterprise,
    "DEVOPS" => .devops,
    _ => throw ArgumentError('Unknown CaPoolTier value: $value'),
  };
}
