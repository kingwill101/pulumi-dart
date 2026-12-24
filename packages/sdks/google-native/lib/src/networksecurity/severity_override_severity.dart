import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Severity level to match.
enum SeverityOverrideSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  severityUnspecified("SEVERITY_UNSPECIFIED"),
  informational("INFORMATIONAL"),
  low("LOW"),
  medium("MEDIUM"),
  high("HIGH"),
  critical("CRITICAL");

  static SeverityOverrideSeverity fromValue(String value) => switch (value) {
    "SEVERITY_UNSPECIFIED" => .severityUnspecified,
    "INFORMATIONAL" => .informational,
    "LOW" => .low,
    "MEDIUM" => .medium,
    "HIGH" => .high,
    "CRITICAL" => .critical,
    _ => throw ArgumentError('Unknown SeverityOverrideSeverity value: $value'),
  };
}
