import 'package:pulumi/pulumi.dart' as pulumi;

/// ExtendedKeyUsageName enum
enum ExtendedKeyUsageName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aNY("ANY"),
  cODESIGNING("CODE_SIGNING"),
  cUSTOM("CUSTOM"),
  eMAILPROTECTION("EMAIL_PROTECTION"),
  iPSECENDSYSTEM("IPSEC_END_SYSTEM"),
  iPSECTUNNEL("IPSEC_TUNNEL"),
  iPSECUSER("IPSEC_USER"),
  nONE("NONE"),
  oCSPSIGNING("OCSP_SIGNING"),
  tIMESTAMPING("TIME_STAMPING"),
  tLSWEBCLIENTAUTHENTICATION("TLS_WEB_CLIENT_AUTHENTICATION"),
  tLSWEBSERVERAUTHENTICATION("TLS_WEB_SERVER_AUTHENTICATION");

  static ExtendedKeyUsageName fromValue(String value) => switch (value) {
    "ANY" => .aNY,
    "CODE_SIGNING" => .cODESIGNING,
    "CUSTOM" => .cUSTOM,
    "EMAIL_PROTECTION" => .eMAILPROTECTION,
    "IPSEC_END_SYSTEM" => .iPSECENDSYSTEM,
    "IPSEC_TUNNEL" => .iPSECTUNNEL,
    "IPSEC_USER" => .iPSECUSER,
    "NONE" => .nONE,
    "OCSP_SIGNING" => .oCSPSIGNING,
    "TIME_STAMPING" => .tIMESTAMPING,
    "TLS_WEB_CLIENT_AUTHENTICATION" => .tLSWEBCLIENTAUTHENTICATION,
    "TLS_WEB_SERVER_AUTHENTICATION" => .tLSWEBSERVERAUTHENTICATION,
    _ => throw ArgumentError('Unknown ExtendedKeyUsageName value: $value'),
  };
}
