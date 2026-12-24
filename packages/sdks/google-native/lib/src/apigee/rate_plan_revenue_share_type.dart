import 'package:pulumi/pulumi.dart' as pulumi;

/// Method used to calculate the revenue that is shared with developers.
enum RatePlanRevenueShareType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  revenueShareTypeUnspecified("REVENUE_SHARE_TYPE_UNSPECIFIED"),
  fixed("FIXED"),
  volumeBanded("VOLUME_BANDED");

  static RatePlanRevenueShareType fromValue(String value) => switch (value) {
    "REVENUE_SHARE_TYPE_UNSPECIFIED" => .revenueShareTypeUnspecified,
    "FIXED" => .fixed,
    "VOLUME_BANDED" => .volumeBanded,
    _ => throw ArgumentError('Unknown RatePlanRevenueShareType value: $value'),
  };
}
