import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the resource is continuously analyzed.
enum DiscoveredContinuousAnalysisContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  continuousAnalysisUnspecified("CONTINUOUS_ANALYSIS_UNSPECIFIED"),
  active("ACTIVE"),
  inactive("INACTIVE");

  static DiscoveredContinuousAnalysisContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "CONTINUOUS_ANALYSIS_UNSPECIFIED" => .continuousAnalysisUnspecified,
    "ACTIVE" => .active,
    "INACTIVE" => .inactive,
    _ => throw ArgumentError(
      'Unknown DiscoveredContinuousAnalysisContaineranalysisV1beta1 value: $value',
    ),
  };
}
