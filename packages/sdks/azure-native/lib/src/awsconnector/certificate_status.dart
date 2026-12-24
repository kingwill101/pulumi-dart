import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum CertificateStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eXPIRED("EXPIRED"),
  fAILED("FAILED"),
  iNACTIVE("INACTIVE"),
  iSSUED("ISSUED"),
  pENDINGVALIDATION("PENDING_VALIDATION"),
  rEVOKED("REVOKED"),
  vALIDATIONTIMEDOUT("VALIDATION_TIMED_OUT");

  static CertificateStatus fromValue(String value) => switch (value) {
    "EXPIRED" => .eXPIRED,
    "FAILED" => .fAILED,
    "INACTIVE" => .iNACTIVE,
    "ISSUED" => .iSSUED,
    "PENDING_VALIDATION" => .pENDINGVALIDATION,
    "REVOKED" => .rEVOKED,
    "VALIDATION_TIMED_OUT" => .vALIDATIONTIMEDOUT,
    _ => throw ArgumentError('Unknown CertificateStatus value: $value'),
  };
}
