import 'package:pulumi/pulumi.dart' as pulumi;

/// Report creation state.
enum ReportStateMigrationcenterV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  pending("PENDING"),
  succeeded("SUCCEEDED"),
  failed("FAILED");

  static ReportStateMigrationcenterV1alpha1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "PENDING" => .pending,
        "SUCCEEDED" => .succeeded,
        "FAILED" => .failed,
        _ => throw ArgumentError(
          'Unknown ReportStateMigrationcenterV1alpha1 value: $value',
        ),
      };
}
