import 'package:pulumi/pulumi.dart' as pulumi;

/// Report creation state.
enum ReportState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  pending("PENDING"),
  succeeded("SUCCEEDED"),
  failed("FAILED");

  static ReportState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "PENDING" => .pending,
    "SUCCEEDED" => .succeeded,
    "FAILED" => .failed,
    _ => throw ArgumentError('Unknown ReportState value: $value'),
  };
}
