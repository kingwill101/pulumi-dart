import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Lowest threat severity that this endpoint will alert on.
enum EndpointSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  severityUnspecified("SEVERITY_UNSPECIFIED"),
  informational("INFORMATIONAL"),
  low("LOW"),
  medium("MEDIUM"),
  high("HIGH"),
  critical("CRITICAL");

  static EndpointSeverity fromValue(String value) => switch (value) {
    "SEVERITY_UNSPECIFIED" => .severityUnspecified,
    "INFORMATIONAL" => .informational,
    "LOW" => .low,
    "MEDIUM" => .medium,
    "HIGH" => .high,
    "CRITICAL" => .critical,
    _ => throw ArgumentError('Unknown EndpointSeverity value: $value'),
  };
}
