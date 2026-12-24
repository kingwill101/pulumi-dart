import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired level of diagnostic data emitted by the cluster.
enum DiagnosticLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOff("Off"),
  valueBasic("Basic"),
  valueEnhanced("Enhanced");

  static DiagnosticLevel fromValue(String value) => switch (value) {
    "Off" => .valueOff,
    "Basic" => .valueBasic,
    "Enhanced" => .valueEnhanced,
    _ => throw ArgumentError('Unknown DiagnosticLevel value: $value'),
  };
}
