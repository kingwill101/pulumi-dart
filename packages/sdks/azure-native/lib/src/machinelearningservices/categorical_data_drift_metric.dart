import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The categorical data drift metric to calculate.
enum CategoricalDataDriftMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jensenShannonDistance("JensenShannonDistance"),
  populationStabilityIndex("PopulationStabilityIndex"),
  pearsonsChiSquaredTest("PearsonsChiSquaredTest");

  static CategoricalDataDriftMetric fromValue(String value) => switch (value) {
    "JensenShannonDistance" => .jensenShannonDistance,
    "PopulationStabilityIndex" => .populationStabilityIndex,
    "PearsonsChiSquaredTest" => .pearsonsChiSquaredTest,
    _ => throw ArgumentError(
      'Unknown CategoricalDataDriftMetric value: $value',
    ),
  };
}
