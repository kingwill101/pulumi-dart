import 'package:pulumi/pulumi.dart' as pulumi;

/// RNM supported protocol types.
enum ProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDoNotUse("DoNotUse"),
  valueIcmp("Icmp"),
  valueTcp("Tcp"),
  valueUdp("Udp"),
  valueGre("Gre"),
  valueEsp("Esp"),
  valueAh("Ah"),
  valueVxlan("Vxlan"),
  valueAll("All");

  static ProtocolType fromValue(String value) => switch (value) {
    "DoNotUse" => .valueDoNotUse,
    "Icmp" => .valueIcmp,
    "Tcp" => .valueTcp,
    "Udp" => .valueUdp,
    "Gre" => .valueGre,
    "Esp" => .valueEsp,
    "Ah" => .valueAh,
    "Vxlan" => .valueVxlan,
    "All" => .valueAll,
    _ => throw ArgumentError('Unknown ProtocolType value: $value'),
  };
}
