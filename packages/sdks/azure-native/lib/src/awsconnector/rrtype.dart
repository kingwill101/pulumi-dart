import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RRType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  a("A"),
  aAAA("AAAA"),
  cAA("CAA"),
  cNAME("CNAME"),
  dS("DS"),
  mX("MX"),
  nAPTR("NAPTR"),
  nS("NS"),
  pTR("PTR"),
  sOA("SOA"),
  sPF("SPF"),
  sRV("SRV"),
  tXT("TXT");

  static RRType fromValue(String value) => switch (value) {
    "A" => .a,
    "AAAA" => .aAAA,
    "CAA" => .cAA,
    "CNAME" => .cNAME,
    "DS" => .dS,
    "MX" => .mX,
    "NAPTR" => .nAPTR,
    "NS" => .nS,
    "PTR" => .pTR,
    "SOA" => .sOA,
    "SPF" => .sPF,
    "SRV" => .sRV,
    "TXT" => .tXT,
    _ => throw ArgumentError('Unknown RRType value: $value'),
  };
}
