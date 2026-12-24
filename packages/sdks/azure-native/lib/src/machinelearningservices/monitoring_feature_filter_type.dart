import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the feature filter to leverage when selecting features to calculate metrics over.
enum MonitoringFeatureFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allFeatures("AllFeatures"),
  topNByAttribution("TopNByAttribution"),
  featureSubset("FeatureSubset");

  static MonitoringFeatureFilterType fromValue(String value) => switch (value) {
    "AllFeatures" => .allFeatures,
    "TopNByAttribution" => .topNByAttribution,
    "FeatureSubset" => .featureSubset,
    _ => throw ArgumentError(
      'Unknown MonitoringFeatureFilterType value: $value',
    ),
  };
}
