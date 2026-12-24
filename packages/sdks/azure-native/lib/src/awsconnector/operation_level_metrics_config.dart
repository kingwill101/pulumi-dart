import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum OperationLevelMetricsConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static OperationLevelMetricsConfig fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "ENABLED" => .eNABLED,
    _ => throw ArgumentError(
      'Unknown OperationLevelMetricsConfig value: $value',
    ),
  };
}
