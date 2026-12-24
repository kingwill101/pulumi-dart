import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. If `RECOMMENDATIONS_FILTERING_ENABLED`, recommendation filtering by attributes is enabled for the model.
enum ModelFilteringOptionRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recommendationsFilteringOptionUnspecified(
    "RECOMMENDATIONS_FILTERING_OPTION_UNSPECIFIED",
  ),
  recommendationsFilteringDisabled("RECOMMENDATIONS_FILTERING_DISABLED"),
  recommendationsFilteringEnabled("RECOMMENDATIONS_FILTERING_ENABLED");

  static ModelFilteringOptionRetailV2alpha fromValue(String value) =>
      switch (value) {
        "RECOMMENDATIONS_FILTERING_OPTION_UNSPECIFIED" =>
          .recommendationsFilteringOptionUnspecified,
        "RECOMMENDATIONS_FILTERING_DISABLED" =>
          .recommendationsFilteringDisabled,
        "RECOMMENDATIONS_FILTERING_ENABLED" => .recommendationsFilteringEnabled,
        _ => throw ArgumentError(
          'Unknown ModelFilteringOptionRetailV2alpha value: $value',
        ),
      };
}
