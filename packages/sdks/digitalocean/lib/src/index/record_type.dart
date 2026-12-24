import 'package:pulumi/pulumi.dart' as pulumi;

enum RecordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  a("A"),
  aAAA("AAAA"),
  cAA("CAA"),
  cNAME("CNAME"),
  mX("MX"),
  nS("NS"),
  tXT("TXT"),
  sRV("SRV");

  static RecordType fromValue(String value) => switch (value) {
    "A" => .a,
    "AAAA" => .aAAA,
    "CAA" => .cAA,
    "CNAME" => .cNAME,
    "MX" => .mX,
    "NS" => .nS,
    "TXT" => .tXT,
    "SRV" => .sRV,
    _ => throw ArgumentError('Unknown RecordType value: $value'),
  };
}
