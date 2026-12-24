import 'package:pulumi/pulumi.dart' as pulumi;

enum ProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("all"),
  tCP("tcp"),
  uDP("udp"),
  iCMP("icmp");

  static ProtocolType fromValue(String value) => switch (value) {
    "all" => .all,
    "tcp" => .tCP,
    "udp" => .uDP,
    "icmp" => .iCMP,
    _ => throw ArgumentError('Unknown ProtocolType value: $value'),
  };
}
