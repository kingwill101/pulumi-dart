import 'package:pulumi/pulumi.dart' as pulumi;

/// Threats impact of the assessment
enum Threats(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccountBreach("accountBreach"),
  valueDataExfiltration("dataExfiltration"),
  valueDataSpillage("dataSpillage"),
  valueMaliciousInsider("maliciousInsider"),
  valueElevationOfPrivilege("elevationOfPrivilege"),
  valueThreatResistance("threatResistance"),
  valueMissingCoverage("missingCoverage"),
  valueDenialOfService("denialOfService");

  static Threats fromValue(String value) => switch (value) {
    "accountBreach" => .valueAccountBreach,
    "dataExfiltration" => .valueDataExfiltration,
    "dataSpillage" => .valueDataSpillage,
    "maliciousInsider" => .valueMaliciousInsider,
    "elevationOfPrivilege" => .valueElevationOfPrivilege,
    "threatResistance" => .valueThreatResistance,
    "missingCoverage" => .valueMissingCoverage,
    "denialOfService" => .valueDenialOfService,
    _ => throw ArgumentError('Unknown Threats value: $value'),
  };
}
