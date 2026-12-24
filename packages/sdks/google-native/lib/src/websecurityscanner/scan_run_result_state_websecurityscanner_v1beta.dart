import 'package:pulumi/pulumi.dart' as pulumi;

/// The result state of the ScanRun. This field is only available after the execution state reaches "FINISHED".
enum ScanRunResultStateWebsecurityscannerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  resultStateUnspecified("RESULT_STATE_UNSPECIFIED"),
  success("SUCCESS"),
  error("ERROR"),
  killed("KILLED");

  static ScanRunResultStateWebsecurityscannerV1beta fromValue(String value) =>
      switch (value) {
        "RESULT_STATE_UNSPECIFIED" => .resultStateUnspecified,
        "SUCCESS" => .success,
        "ERROR" => .error,
        "KILLED" => .killed,
        _ => throw ArgumentError(
          'Unknown ScanRunResultStateWebsecurityscannerV1beta value: $value',
        ),
      };
}
