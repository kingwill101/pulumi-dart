import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of discovery for the resource.
enum DiscoveredAnalysisStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  analysisStatusUnspecified("ANALYSIS_STATUS_UNSPECIFIED"),
  pending("PENDING"),
  scanning("SCANNING"),
  complete("COMPLETE"),
  finishedSuccess("FINISHED_SUCCESS"),
  finishedFailed("FINISHED_FAILED"),
  finishedUnsupported("FINISHED_UNSUPPORTED");

  static DiscoveredAnalysisStatus fromValue(String value) => switch (value) {
    "ANALYSIS_STATUS_UNSPECIFIED" => .analysisStatusUnspecified,
    "PENDING" => .pending,
    "SCANNING" => .scanning,
    "COMPLETE" => .complete,
    "FINISHED_SUCCESS" => .finishedSuccess,
    "FINISHED_FAILED" => .finishedFailed,
    "FINISHED_UNSUPPORTED" => .finishedUnsupported,
    _ => throw ArgumentError('Unknown DiscoveredAnalysisStatus value: $value'),
  };
}
