import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the network bandwidth tier for the NodePool for traffic to external/public IP addresses.
enum NetworkPerformanceConfigExternalIpEgressBandwidthTier(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  tier1("TIER_1");

  static NetworkPerformanceConfigExternalIpEgressBandwidthTier fromValue(
    String value,
  ) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "TIER_1" => .tier1,
    _ => throw ArgumentError(
      'Unknown NetworkPerformanceConfigExternalIpEgressBandwidthTier value: $value',
    ),
  };
}
