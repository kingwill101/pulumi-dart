import 'package:pulumi/pulumi.dart' as pulumi;

/// The algorithm to use for autoscaling.
enum AutoscalingSettingsAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoscalingAlgorithmUnknown("AUTOSCALING_ALGORITHM_UNKNOWN"),
  autoscalingAlgorithmNone("AUTOSCALING_ALGORITHM_NONE"),
  autoscalingAlgorithmBasic("AUTOSCALING_ALGORITHM_BASIC");

  static AutoscalingSettingsAlgorithm fromValue(String value) =>
      switch (value) {
        "AUTOSCALING_ALGORITHM_UNKNOWN" => .autoscalingAlgorithmUnknown,
        "AUTOSCALING_ALGORITHM_NONE" => .autoscalingAlgorithmNone,
        "AUTOSCALING_ALGORITHM_BASIC" => .autoscalingAlgorithmBasic,
        _ => throw ArgumentError(
          'Unknown AutoscalingSettingsAlgorithm value: $value',
        ),
      };
}
