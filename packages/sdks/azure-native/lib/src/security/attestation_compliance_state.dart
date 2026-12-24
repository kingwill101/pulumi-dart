import 'package:pulumi/pulumi.dart' as pulumi;

/// Attest category of this assignment
enum AttestationComplianceState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("unknown"),
  compliant("compliant"),
  nonCompliant("nonCompliant");

  static AttestationComplianceState fromValue(String value) => switch (value) {
    "unknown" => .unknown,
    "compliant" => .compliant,
    "nonCompliant" => .nonCompliant,
    _ => throw ArgumentError(
      'Unknown AttestationComplianceState value: $value',
    ),
  };
}
