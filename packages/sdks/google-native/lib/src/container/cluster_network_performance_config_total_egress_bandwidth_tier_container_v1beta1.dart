import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the total network bandwidth tier for the NodePool.
enum ClusterNetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  tier1("TIER_1");

  static ClusterNetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1
  fromValue(String value) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "TIER_1" => .tier1,
    _ => throw ArgumentError(
      'Unknown ClusterNetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1 value: $value',
    ),
  };
}
