import 'package:pulumi/pulumi.dart' as pulumi;

/// Network protocol this resource applies to.
enum NetworkProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAny("Any"),
  valueTCP("TCP"),
  valueUDP("UDP"),
  valueICMP("ICMP");

  static NetworkProtocol fromValue(String value) => switch (value) {
    "Any" => .valueAny,
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    "ICMP" => .valueICMP,
    _ => throw ArgumentError('Unknown NetworkProtocol value: $value'),
  };
}
