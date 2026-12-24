import 'package:pulumi/pulumi.dart' as pulumi;

/// WDAC Compliance Assignment
enum ComplianceAssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  applyAndAutoCorrect("ApplyAndAutoCorrect");

  static ComplianceAssignmentType fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "ApplyAndAutoCorrect" => .applyAndAutoCorrect,
    _ => throw ArgumentError('Unknown ComplianceAssignmentType value: $value'),
  };
}
