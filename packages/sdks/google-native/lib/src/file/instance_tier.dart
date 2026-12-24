import 'package:pulumi/pulumi.dart' as pulumi;

/// The service tier of the instance.
enum InstanceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  standard("STANDARD"),
  premium("PREMIUM"),
  basicHdd("BASIC_HDD"),
  basicSsd("BASIC_SSD"),
  highScaleSsd("HIGH_SCALE_SSD"),
  enterprise("ENTERPRISE"),
  zonal("ZONAL"),
  regional("REGIONAL");

  static InstanceTier fromValue(String value) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "STANDARD" => .standard,
    "PREMIUM" => .premium,
    "BASIC_HDD" => .basicHdd,
    "BASIC_SSD" => .basicSsd,
    "HIGH_SCALE_SSD" => .highScaleSsd,
    "ENTERPRISE" => .enterprise,
    "ZONAL" => .zonal,
    "REGIONAL" => .regional,
    _ => throw ArgumentError('Unknown InstanceTier value: $value'),
  };
}
