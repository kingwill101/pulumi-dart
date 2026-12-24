import 'package:pulumi/pulumi.dart' as pulumi;

/// Compliance standard that can be associated with a workspace.
enum ComplianceStandard(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNONE("NONE"),
  valueHIPAA("HIPAA"),
  valuePCIDSS("PCI_DSS"),
  valueCYBERESSENTIALPLUS("CYBER_ESSENTIAL_PLUS"),
  valueFEDRAMPHIGH("FEDRAMP_HIGH"),
  valueCANADAPROTECTEDB("CANADA_PROTECTED_B"),
  valueIRAPPROTECTED("IRAP_PROTECTED"),
  valueISMAP("ISMAP"),
  valueHITRUST("HITRUST"),
  valueKFSI("K_FSI");

  static ComplianceStandard fromValue(String value) => switch (value) {
    "NONE" => .valueNONE,
    "HIPAA" => .valueHIPAA,
    "PCI_DSS" => .valuePCIDSS,
    "CYBER_ESSENTIAL_PLUS" => .valueCYBERESSENTIALPLUS,
    "FEDRAMP_HIGH" => .valueFEDRAMPHIGH,
    "CANADA_PROTECTED_B" => .valueCANADAPROTECTEDB,
    "IRAP_PROTECTED" => .valueIRAPPROTECTED,
    "ISMAP" => .valueISMAP,
    "HITRUST" => .valueHITRUST,
    "K_FSI" => .valueKFSI,
    _ => throw ArgumentError('Unknown ComplianceStandard value: $value'),
  };
}
