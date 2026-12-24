import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ComplianceSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cRITICAL("CRITICAL"),
  hIGH("HIGH"),
  iNFORMATIONAL("INFORMATIONAL"),
  lOW("LOW"),
  mEDIUM("MEDIUM"),
  uNSPECIFIED("UNSPECIFIED");

  static ComplianceSeverity fromValue(String value) => switch (value) {
    "CRITICAL" => .cRITICAL,
    "HIGH" => .hIGH,
    "INFORMATIONAL" => .iNFORMATIONAL,
    "LOW" => .lOW,
    "MEDIUM" => .mEDIUM,
    "UNSPECIFIED" => .uNSPECIFIED,
    _ => throw ArgumentError('Unknown ComplianceSeverity value: $value'),
  };
}
