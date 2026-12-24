import 'package:pulumi/pulumi.dart' as pulumi;

/// Aggregation type for child dependencies.
enum DependenciesAggregationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  worstOf("WorstOf"),
  thresholds("Thresholds");

  static DependenciesAggregationType fromValue(String value) => switch (value) {
    "WorstOf" => .worstOf,
    "Thresholds" => .thresholds,
    _ => throw ArgumentError(
      'Unknown DependenciesAggregationType value: $value',
    ),
  };
}
