import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the service.
enum ServiceTierMetastoreV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  developer("DEVELOPER"),
  enterprise("ENTERPRISE");

  static ServiceTierMetastoreV1beta fromValue(String value) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "DEVELOPER" => .developer,
    "ENTERPRISE" => .enterprise,
    _ => throw ArgumentError(
      'Unknown ServiceTierMetastoreV1beta value: $value',
    ),
  };
}
