import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the balance between cost and performance.
enum PredictionPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  balanced("Balanced"),
  mostCostEffective("MostCostEffective"),
  moreCostEffective("MoreCostEffective"),
  morePerformance("MorePerformance"),
  bestPerformance("BestPerformance");

  static PredictionPreference fromValue(String value) => switch (value) {
    "Balanced" => .balanced,
    "MostCostEffective" => .mostCostEffective,
    "MoreCostEffective" => .moreCostEffective,
    "MorePerformance" => .morePerformance,
    "BestPerformance" => .bestPerformance,
    _ => throw ArgumentError('Unknown PredictionPreference value: $value'),
  };
}
