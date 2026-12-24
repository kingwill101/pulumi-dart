import 'package:pulumi/pulumi.dart' as pulumi;

enum GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  searchAddOnUnspecified("SEARCH_ADD_ON_UNSPECIFIED"),
  searchAddOnLlm("SEARCH_ADD_ON_LLM");

  static GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem
  fromValue(String value) => switch (value) {
    "SEARCH_ADD_ON_UNSPECIFIED" => .searchAddOnUnspecified,
    "SEARCH_ADD_ON_LLM" => .searchAddOnLlm,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem value: $value',
    ),
  };
}
