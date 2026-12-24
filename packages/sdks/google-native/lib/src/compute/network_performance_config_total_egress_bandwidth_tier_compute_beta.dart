import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  tier1("TIER_1");

  static NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "DEFAULT" => .default_,
    "TIER_1" => .tier1,
    _ => throw ArgumentError(
      'Unknown NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta value: $value',
    ),
  };
}
