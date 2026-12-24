import 'package:pulumi/pulumi.dart' as pulumi;

enum RecordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueA("A"),
  valueAAAA("AAAA"),
  valueCNAME("CNAME"),
  valueCAA("CAA"),
  valueMX("MX"),
  valueNAPTR("NAPTR"),
  valueNS("NS"),
  valuePTR("PTR"),
  valueSOA("SOA"),
  valueSPF("SPF"),
  valueSRV("SRV"),
  valueTXT("TXT");

  static RecordType fromValue(String value) => switch (value) {
    "A" => .valueA,
    "AAAA" => .valueAAAA,
    "CNAME" => .valueCNAME,
    "CAA" => .valueCAA,
    "MX" => .valueMX,
    "NAPTR" => .valueNAPTR,
    "NS" => .valueNS,
    "PTR" => .valuePTR,
    "SOA" => .valueSOA,
    "SPF" => .valueSPF,
    "SRV" => .valueSRV,
    "TXT" => .valueTXT,
    _ => throw ArgumentError('Unknown RecordType value: $value'),
  };
}
