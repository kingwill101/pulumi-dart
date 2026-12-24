import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of discovery for the resource.
enum DiscoveredAnalysisStatusContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  analysisStatusUnspecified("ANALYSIS_STATUS_UNSPECIFIED"),
  pending("PENDING"),
  scanning("SCANNING"),
  finishedSuccess("FINISHED_SUCCESS"),
  complete("COMPLETE"),
  finishedFailed("FINISHED_FAILED"),
  finishedUnsupported("FINISHED_UNSUPPORTED");

  static DiscoveredAnalysisStatusContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "ANALYSIS_STATUS_UNSPECIFIED" => .analysisStatusUnspecified,
    "PENDING" => .pending,
    "SCANNING" => .scanning,
    "FINISHED_SUCCESS" => .finishedSuccess,
    "COMPLETE" => .complete,
    "FINISHED_FAILED" => .finishedFailed,
    "FINISHED_UNSUPPORTED" => .finishedUnsupported,
    _ => throw ArgumentError(
      'Unknown DiscoveredAnalysisStatusContaineranalysisV1beta1 value: $value',
    ),
  };
}
