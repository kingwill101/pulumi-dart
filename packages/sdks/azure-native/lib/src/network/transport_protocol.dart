import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference to the transport protocol used by the load balancing rule.
enum TransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUdp("Udp"),
  valueTcp("Tcp"),
  valueAll("All");

  static TransportProtocol fromValue(String value) => switch (value) {
    "Udp" => .valueUdp,
    "Tcp" => .valueTcp,
    "All" => .valueAll,
    _ => throw ArgumentError('Unknown TransportProtocol value: $value'),
  };
}
