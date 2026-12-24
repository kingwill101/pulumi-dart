import 'package:pulumi/pulumi.dart' as pulumi;

enum CisBenchmarkSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  severityUnspecified("SEVERITY_UNSPECIFIED"),
  minimal("MINIMAL"),
  low("LOW"),
  medium("MEDIUM"),
  high("HIGH"),
  critical("CRITICAL");

  static CisBenchmarkSeverity fromValue(String value) => switch (value) {
    "SEVERITY_UNSPECIFIED" => .severityUnspecified,
    "MINIMAL" => .minimal,
    "LOW" => .low,
    "MEDIUM" => .medium,
    "HIGH" => .high,
    "CRITICAL" => .critical,
    _ => throw ArgumentError('Unknown CisBenchmarkSeverity value: $value'),
  };
}
