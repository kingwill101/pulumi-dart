import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity level of this CIS benchmark check.
enum CisBenchmarkSeverityContaineranalysisV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  severityUnspecified("SEVERITY_UNSPECIFIED"),
  minimal("MINIMAL"),
  low("LOW"),
  medium("MEDIUM"),
  high("HIGH"),
  critical("CRITICAL");

  static CisBenchmarkSeverityContaineranalysisV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "SEVERITY_UNSPECIFIED" => .severityUnspecified,
    "MINIMAL" => .minimal,
    "LOW" => .low,
    "MEDIUM" => .medium,
    "HIGH" => .high,
    "CRITICAL" => .critical,
    _ => throw ArgumentError(
      'Unknown CisBenchmarkSeverityContaineranalysisV1alpha1 value: $value',
    ),
  };
}
