import 'package:pulumi/pulumi.dart' as pulumi;

/// The search feature tier of this engine. Different tiers might have different pricing. To learn more, please check the pricing documentation. Defaults to SearchTier.SEARCH_TIER_STANDARD if not specified.
enum GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  searchTierUnspecified("SEARCH_TIER_UNSPECIFIED"),
  searchTierStandard("SEARCH_TIER_STANDARD"),
  searchTierEnterprise("SEARCH_TIER_ENTERPRISE");

  static GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier
  fromValue(String value) => switch (value) {
    "SEARCH_TIER_UNSPECIFIED" => .searchTierUnspecified,
    "SEARCH_TIER_STANDARD" => .searchTierStandard,
    "SEARCH_TIER_ENTERPRISE" => .searchTierEnterprise,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier value: $value',
    ),
  };
}
