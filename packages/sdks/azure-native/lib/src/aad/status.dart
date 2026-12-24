import 'package:pulumi/pulumi.dart' as pulumi;

/// Status for individual validator after running diagnostics.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueRunning("Running"),
  valueOK("OK"),
  valueFailure("Failure"),
  valueWarning("Warning"),
  valueSkipped("Skipped");

  static Status fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Running" => .valueRunning,
    "OK" => .valueOK,
    "Failure" => .valueFailure,
    "Warning" => .valueWarning,
    "Skipped" => .valueSkipped,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
