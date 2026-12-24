import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration Strategy.
enum MigrationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  optimizeForCost("OptimizeForCost"),
  iaaSOnly("IaaSOnly"),
  optimizeForPaas("OptimizeForPaas"),
  aVSOnly("AVSOnly");

  static MigrationStrategy fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "OptimizeForCost" => .optimizeForCost,
    "IaaSOnly" => .iaaSOnly,
    "OptimizeForPaas" => .optimizeForPaas,
    "AVSOnly" => .aVSOnly,
    _ => throw ArgumentError('Unknown MigrationStrategy value: $value'),
  };
}
