import 'package:pulumi/pulumi.dart' as pulumi;

/// Severity of issue. Required.
enum TestIssueSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedSeverity("unspecifiedSeverity"),
  info("info"),
  suggestion("suggestion"),
  warning("warning"),
  severe("severe");

  static TestIssueSeverity fromValue(String value) => switch (value) {
    "unspecifiedSeverity" => .unspecifiedSeverity,
    "info" => .info,
    "suggestion" => .suggestion,
    "warning" => .warning,
    "severe" => .severe,
    _ => throw ArgumentError('Unknown TestIssueSeverity value: $value'),
  };
}
