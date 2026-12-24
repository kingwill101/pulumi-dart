import 'package:pulumi/pulumi.dart' as pulumi;

/// Set FlexRS goal for the job. https://cloud.google.com/dataflow/docs/guides/flexrs
enum GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentFlexrsGoal(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  flexrsUnspecified("FLEXRS_UNSPECIFIED"),
  flexrsSpeedOptimized("FLEXRS_SPEED_OPTIMIZED"),
  flexrsCostOptimized("FLEXRS_COST_OPTIMIZED");

  static GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentFlexrsGoal
  fromValue(String value) => switch (value) {
    "FLEXRS_UNSPECIFIED" => .flexrsUnspecified,
    "FLEXRS_SPEED_OPTIMIZED" => .flexrsSpeedOptimized,
    "FLEXRS_COST_OPTIMIZED" => .flexrsCostOptimized,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentFlexrsGoal value: $value',
    ),
  };
}
