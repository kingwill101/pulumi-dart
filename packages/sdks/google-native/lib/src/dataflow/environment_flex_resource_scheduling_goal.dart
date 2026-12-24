import 'package:pulumi/pulumi.dart' as pulumi;

/// Which Flexible Resource Scheduling mode to run in.
enum EnvironmentFlexResourceSchedulingGoal(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  flexrsUnspecified("FLEXRS_UNSPECIFIED"),
  flexrsSpeedOptimized("FLEXRS_SPEED_OPTIMIZED"),
  flexrsCostOptimized("FLEXRS_COST_OPTIMIZED");

  static EnvironmentFlexResourceSchedulingGoal fromValue(String value) =>
      switch (value) {
        "FLEXRS_UNSPECIFIED" => .flexrsUnspecified,
        "FLEXRS_SPEED_OPTIMIZED" => .flexrsSpeedOptimized,
        "FLEXRS_COST_OPTIMIZED" => .flexrsCostOptimized,
        _ => throw ArgumentError(
          'Unknown EnvironmentFlexResourceSchedulingGoal value: $value',
        ),
      };
}
