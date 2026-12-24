// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_engine_search_engine_config_search_add_ons_item.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_search_engine_config_search_tier.dart';

/// Configurations for a Search Engine.
class const GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfig({
  /// The add-on that this search engine enables.
  final pulumi.Input<
    List<
      GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem
    >?
  >?
  searchAddOns,

  /// The search feature tier of this engine. Different tiers might have different pricing. To learn more, please check the pricing documentation. Defaults to SearchTier.SEARCH_TIER_STANDARD if not specified.
  final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier?
  >?
  searchTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchAddOns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem
            >,
            List<String>
          >(
            searchAddOns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'searchTier':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier,
            String
          >(searchTier, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchAddOns: pulumi.decodeOptionalInput(
        map['searchAddOns'],
        (value) => pulumi.decodeEnumList(
          value,
          GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchAddOnsItem
              .fromValue,
        ),
      ),
      searchTier: pulumi.decodeEnumOptionalInput(
        map['searchTier'],
        GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigSearchTier
            .fromValue,
      ),
    );
  }
}
