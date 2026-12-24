import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyUsageName enum
enum KeyUsageName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aNY("ANY"),
  cERTIFICATESIGNING("CERTIFICATE_SIGNING"),
  cRLSIGNING("CRL_SIGNING"),
  cUSTOM("CUSTOM"),
  dATAENCIPHERMENT("DATA_ENCIPHERMENT"),
  dECIPHERONLY("DECIPHER_ONLY"),
  dIGITALSIGNATURE("DIGITAL_SIGNATURE"),
  eNCIPHERONLY("ENCIPHER_ONLY"),
  kEYAGREEMENT("KEY_AGREEMENT"),
  kEYENCIPHERMENT("KEY_ENCIPHERMENT"),
  nONREPUDIATION("NON_REPUDIATION");

  static KeyUsageName fromValue(String value) => switch (value) {
    "ANY" => .aNY,
    "CERTIFICATE_SIGNING" => .cERTIFICATESIGNING,
    "CRL_SIGNING" => .cRLSIGNING,
    "CUSTOM" => .cUSTOM,
    "DATA_ENCIPHERMENT" => .dATAENCIPHERMENT,
    "DECIPHER_ONLY" => .dECIPHERONLY,
    "DIGITAL_SIGNATURE" => .dIGITALSIGNATURE,
    "ENCIPHER_ONLY" => .eNCIPHERONLY,
    "KEY_AGREEMENT" => .kEYAGREEMENT,
    "KEY_ENCIPHERMENT" => .kEYENCIPHERMENT,
    "NON_REPUDIATION" => .nONREPUDIATION,
    _ => throw ArgumentError('Unknown KeyUsageName value: $value'),
  };
}
