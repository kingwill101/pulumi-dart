import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The categorical prediction drift metric to calculate.
enum CategoricalPredictionDriftMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jensenShannonDistance("JensenShannonDistance"),
  populationStabilityIndex("PopulationStabilityIndex"),
  pearsonsChiSquaredTest("PearsonsChiSquaredTest");

  static CategoricalPredictionDriftMetric fromValue(String value) =>
      switch (value) {
        "JensenShannonDistance" => .jensenShannonDistance,
        "PopulationStabilityIndex" => .populationStabilityIndex,
        "PearsonsChiSquaredTest" => .pearsonsChiSquaredTest,
        _ => throw ArgumentError(
          'Unknown CategoricalPredictionDriftMetric value: $value',
        ),
      };
}
