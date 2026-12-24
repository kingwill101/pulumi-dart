import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the total network bandwidth tier for NodePools in the cluster.
enum ClusterNetworkPerformanceConfigTotalEgressBandwidthTier(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  tier1("TIER_1");

  static ClusterNetworkPerformanceConfigTotalEgressBandwidthTier fromValue(
    String value,
  ) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "TIER_1" => .tier1,
    _ => throw ArgumentError(
      'Unknown ClusterNetworkPerformanceConfigTotalEgressBandwidthTier value: $value',
    ),
  };
}
