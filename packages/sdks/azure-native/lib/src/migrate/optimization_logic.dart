import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets SQL optimization logic.
enum OptimizationLogic(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMinimizeCost("MinimizeCost"),
  valueModernizeToPaaS("ModernizeToPaaS"),
  valueModernizeToAzureSqlMi("ModernizeToAzureSqlMi"),
  valueModernizeToAzureSqlDb("ModernizeToAzureSqlDb");

  static OptimizationLogic fromValue(String value) => switch (value) {
    "MinimizeCost" => .valueMinimizeCost,
    "ModernizeToPaaS" => .valueModernizeToPaaS,
    "ModernizeToAzureSqlMi" => .valueModernizeToAzureSqlMi,
    "ModernizeToAzureSqlDb" => .valueModernizeToAzureSqlDb,
    _ => throw ArgumentError('Unknown OptimizationLogic value: $value'),
  };
}
