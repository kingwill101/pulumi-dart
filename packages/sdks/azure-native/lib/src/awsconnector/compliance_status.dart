import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ComplianceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cOMPLIANT("COMPLIANT"),
  nONCOMPLIANT("NON_COMPLIANT");

  static ComplianceStatus fromValue(String value) => switch (value) {
    "COMPLIANT" => .cOMPLIANT,
    "NON_COMPLIANT" => .nONCOMPLIANT,
    _ => throw ArgumentError('Unknown ComplianceStatus value: $value'),
  };
}
