import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The numerical data drift metric to calculate.
enum NumericalDataDriftMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jensenShannonDistance("JensenShannonDistance"),
  populationStabilityIndex("PopulationStabilityIndex"),
  normalizedWassersteinDistance("NormalizedWassersteinDistance"),
  twoSampleKolmogorovSmirnovTest("TwoSampleKolmogorovSmirnovTest");

  static NumericalDataDriftMetric fromValue(String value) => switch (value) {
    "JensenShannonDistance" => .jensenShannonDistance,
    "PopulationStabilityIndex" => .populationStabilityIndex,
    "NormalizedWassersteinDistance" => .normalizedWassersteinDistance,
    "TwoSampleKolmogorovSmirnovTest" => .twoSampleKolmogorovSmirnovTest,
    _ => throw ArgumentError('Unknown NumericalDataDriftMetric value: $value'),
  };
}
