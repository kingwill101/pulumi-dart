import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference to the transport protocol used by the load balancing rule.
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTcp("tcp"),
  valueUdp("udp");

  static Protocol fromValue(String value) => switch (value) {
    "tcp" => .valueTcp,
    "udp" => .valueUdp,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
