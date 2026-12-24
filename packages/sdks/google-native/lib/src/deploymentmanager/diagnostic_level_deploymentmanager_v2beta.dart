import 'package:pulumi/pulumi.dart' as pulumi;

/// Level to record this diagnostic.
enum DiagnosticLevelDeploymentmanagerV2beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  information("INFORMATION"),
  warning("WARNING"),
  error("ERROR");

  static DiagnosticLevelDeploymentmanagerV2beta fromValue(String value) =>
      switch (value) {
        "UNKNOWN" => .unknown,
        "INFORMATION" => .information,
        "WARNING" => .warning,
        "ERROR" => .error,
        _ => throw ArgumentError(
          'Unknown DiagnosticLevelDeploymentmanagerV2beta value: $value',
        ),
      };
}
