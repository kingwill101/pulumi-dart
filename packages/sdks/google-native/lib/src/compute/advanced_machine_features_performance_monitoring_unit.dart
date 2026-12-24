import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Performance Monitoring Unit requested on instance.
enum AdvancedMachineFeaturesPerformanceMonitoringUnit(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  architectural("ARCHITECTURAL"),
  enhanced("ENHANCED"),
  performanceMonitoringUnitUnspecified(
    "PERFORMANCE_MONITORING_UNIT_UNSPECIFIED",
  ),
  standard("STANDARD");

  static AdvancedMachineFeaturesPerformanceMonitoringUnit fromValue(
    String value,
  ) => switch (value) {
    "ARCHITECTURAL" => .architectural,
    "ENHANCED" => .enhanced,
    "PERFORMANCE_MONITORING_UNIT_UNSPECIFIED" =>
      .performanceMonitoringUnitUnspecified,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown AdvancedMachineFeaturesPerformanceMonitoringUnit value: $value',
    ),
  };
}
