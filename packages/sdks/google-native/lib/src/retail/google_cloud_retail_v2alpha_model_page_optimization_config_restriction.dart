import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. How to restrict results across panels e.g. can the same ServingConfig be shown on multiple panels at once. If unspecified, default to `UNIQUE_MODEL_RESTRICTION`.
enum GoogleCloudRetailV2alphaModelPageOptimizationConfigRestriction(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  restrictionUnspecified("RESTRICTION_UNSPECIFIED"),
  noRestriction("NO_RESTRICTION"),
  uniqueServingConfigRestriction("UNIQUE_SERVING_CONFIG_RESTRICTION"),
  uniqueModelRestriction("UNIQUE_MODEL_RESTRICTION"),
  uniqueModelTypeRestriction("UNIQUE_MODEL_TYPE_RESTRICTION");

  static GoogleCloudRetailV2alphaModelPageOptimizationConfigRestriction
  fromValue(String value) => switch (value) {
    "RESTRICTION_UNSPECIFIED" => .restrictionUnspecified,
    "NO_RESTRICTION" => .noRestriction,
    "UNIQUE_SERVING_CONFIG_RESTRICTION" => .uniqueServingConfigRestriction,
    "UNIQUE_MODEL_RESTRICTION" => .uniqueModelRestriction,
    "UNIQUE_MODEL_TYPE_RESTRICTION" => .uniqueModelTypeRestriction,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRetailV2alphaModelPageOptimizationConfigRestriction value: $value',
    ),
  };
}
