import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The numerical prediction drift metric to calculate.
enum NumericalPredictionDriftMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jensenShannonDistance("JensenShannonDistance"),
  populationStabilityIndex("PopulationStabilityIndex"),
  normalizedWassersteinDistance("NormalizedWassersteinDistance"),
  twoSampleKolmogorovSmirnovTest("TwoSampleKolmogorovSmirnovTest");

  static NumericalPredictionDriftMetric fromValue(String value) =>
      switch (value) {
        "JensenShannonDistance" => .jensenShannonDistance,
        "PopulationStabilityIndex" => .populationStabilityIndex,
        "NormalizedWassersteinDistance" => .normalizedWassersteinDistance,
        "TwoSampleKolmogorovSmirnovTest" => .twoSampleKolmogorovSmirnovTest,
        _ => throw ArgumentError(
          'Unknown NumericalPredictionDriftMetric value: $value',
        ),
      };
}
