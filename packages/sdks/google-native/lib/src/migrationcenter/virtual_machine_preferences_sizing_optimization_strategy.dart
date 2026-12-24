import 'package:pulumi/pulumi.dart' as pulumi;

/// Sizing optimization strategy specifies the preferred strategy used when extrapolating usage data to calculate insights and recommendations for a virtual machine. If you are unsure which value to set, a moderate sizing optimization strategy is often a good value to start with.
enum VirtualMachinePreferencesSizingOptimizationStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sizingOptimizationStrategyUnspecified(
    "SIZING_OPTIMIZATION_STRATEGY_UNSPECIFIED",
  ),
  sizingOptimizationStrategySameAsSource(
    "SIZING_OPTIMIZATION_STRATEGY_SAME_AS_SOURCE",
  ),
  sizingOptimizationStrategyModerate("SIZING_OPTIMIZATION_STRATEGY_MODERATE"),
  sizingOptimizationStrategyAggressive(
    "SIZING_OPTIMIZATION_STRATEGY_AGGRESSIVE",
  );

  static VirtualMachinePreferencesSizingOptimizationStrategy fromValue(
    String value,
  ) => switch (value) {
    "SIZING_OPTIMIZATION_STRATEGY_UNSPECIFIED" =>
      .sizingOptimizationStrategyUnspecified,
    "SIZING_OPTIMIZATION_STRATEGY_SAME_AS_SOURCE" =>
      .sizingOptimizationStrategySameAsSource,
    "SIZING_OPTIMIZATION_STRATEGY_MODERATE" =>
      .sizingOptimizationStrategyModerate,
    "SIZING_OPTIMIZATION_STRATEGY_AGGRESSIVE" =>
      .sizingOptimizationStrategyAggressive,
    _ => throw ArgumentError(
      'Unknown VirtualMachinePreferencesSizingOptimizationStrategy value: $value',
    ),
  };
}
