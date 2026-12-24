import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ScanStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCTIVE("ACTIVE"),
  cOMPLETE("COMPLETE"),
  fAILED("FAILED"),
  fINDINGSUNAVAILABLE("FINDINGS_UNAVAILABLE"),
  iNPROGRESS("IN_PROGRESS"),
  pENDING("PENDING"),
  sCANELIGIBILITYEXPIRED("SCAN_ELIGIBILITY_EXPIRED"),
  uNSUPPORTEDIMAGE("UNSUPPORTED_IMAGE");

  static ScanStatus fromValue(String value) => switch (value) {
    "ACTIVE" => .aCTIVE,
    "COMPLETE" => .cOMPLETE,
    "FAILED" => .fAILED,
    "FINDINGS_UNAVAILABLE" => .fINDINGSUNAVAILABLE,
    "IN_PROGRESS" => .iNPROGRESS,
    "PENDING" => .pENDING,
    "SCAN_ELIGIBILITY_EXPIRED" => .sCANELIGIBILITYEXPIRED,
    "UNSUPPORTED_IMAGE" => .uNSUPPORTEDIMAGE,
    _ => throw ArgumentError('Unknown ScanStatus value: $value'),
  };
}
