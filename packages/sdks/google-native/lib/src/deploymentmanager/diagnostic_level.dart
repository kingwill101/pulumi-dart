import 'package:pulumi/pulumi.dart' as pulumi;

/// Level to record this diagnostic.
enum DiagnosticLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  information("INFORMATION"),
  warning("WARNING"),
  error("ERROR");

  static DiagnosticLevel fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "INFORMATION" => .information,
    "WARNING" => .warning,
    "ERROR" => .error,
    _ => throw ArgumentError('Unknown DiagnosticLevel value: $value'),
  };
}
