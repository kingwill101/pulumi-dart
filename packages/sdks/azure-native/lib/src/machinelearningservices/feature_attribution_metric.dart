import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The feature attribution metric to calculate.
enum FeatureAttributionMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  normalizedDiscountedCumulativeGain("NormalizedDiscountedCumulativeGain");

  static FeatureAttributionMetric fromValue(String value) => switch (value) {
    "NormalizedDiscountedCumulativeGain" => .normalizedDiscountedCumulativeGain,
    _ => throw ArgumentError('Unknown FeatureAttributionMetric value: $value'),
  };
}
