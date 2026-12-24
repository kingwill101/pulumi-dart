import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides the state of this Vulnerability assessment.
enum VexAssessmentStateContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  affected("AFFECTED"),
  notAffected("NOT_AFFECTED"),
  fixed("FIXED"),
  underInvestigation("UNDER_INVESTIGATION");

  static VexAssessmentStateContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "AFFECTED" => .affected,
        "NOT_AFFECTED" => .notAffected,
        "FIXED" => .fixed,
        "UNDER_INVESTIGATION" => .underInvestigation,
        _ => throw ArgumentError(
          'Unknown VexAssessmentStateContaineranalysisV1beta1 value: $value',
        ),
      };
}
