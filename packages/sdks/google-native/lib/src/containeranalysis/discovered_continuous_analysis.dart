import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the resource is continuously analyzed.
enum DiscoveredContinuousAnalysis(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  continuousAnalysisUnspecified("CONTINUOUS_ANALYSIS_UNSPECIFIED"),
  active("ACTIVE"),
  inactive("INACTIVE");

  static DiscoveredContinuousAnalysis fromValue(String value) =>
      switch (value) {
        "CONTINUOUS_ANALYSIS_UNSPECIFIED" => .continuousAnalysisUnspecified,
        "ACTIVE" => .active,
        "INACTIVE" => .inactive,
        _ => throw ArgumentError(
          'Unknown DiscoveredContinuousAnalysis value: $value',
        ),
      };
}
