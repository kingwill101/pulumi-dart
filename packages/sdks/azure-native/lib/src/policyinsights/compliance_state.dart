import 'package:pulumi/pulumi.dart' as pulumi;

/// The compliance state that should be set on the resource.
enum ComplianceState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  compliant("Compliant"),
  nonCompliant("NonCompliant"),
  unknown("Unknown");

  static ComplianceState fromValue(String value) => switch (value) {
    "Compliant" => .compliant,
    "NonCompliant" => .nonCompliant,
    "Unknown" => .unknown,
    _ => throw ArgumentError('Unknown ComplianceState value: $value'),
  };
}
