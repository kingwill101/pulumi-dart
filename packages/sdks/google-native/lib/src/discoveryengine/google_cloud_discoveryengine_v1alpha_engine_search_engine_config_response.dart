// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configurations for a Search Engine.
class const GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigResponse({
  /// The add-on that this search engine enables.
  required final pulumi.Input<List<String>> searchAddOns,

  /// The search feature tier of this engine. Different tiers might have different pricing. To learn more, please check the pricing documentation. Defaults to SearchTier.SEARCH_TIER_STANDARD if not specified.
  required final pulumi.Input<String> searchTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchAddOns': searchAddOns,
      'searchTier': searchTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchAddOns: pulumi.decodeInput(
        map['searchAddOns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      searchTier: pulumi.decodeInput(map['searchTier'], pulumi.decodeString),
    );
  }
}
