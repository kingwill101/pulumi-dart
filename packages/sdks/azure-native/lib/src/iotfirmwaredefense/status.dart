import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of firmware scan.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueExtracting("Extracting"),
  valueAnalyzing("Analyzing"),
  valueReady("Ready"),
  valueError("Error");

  static Status fromValue(String value) => switch (value) {
    "Pending" => .valuePending,
    "Extracting" => .valueExtracting,
    "Analyzing" => .valueAnalyzing,
    "Ready" => .valueReady,
    "Error" => .valueError,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
