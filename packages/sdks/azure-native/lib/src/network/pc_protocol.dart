import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol to be filtered on.
enum PcProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP"),
  valueAny("Any");

  static PcProtocol fromValue(String value) => switch (value) {
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    "Any" => .valueAny,
    _ => throw ArgumentError('Unknown PcProtocol value: $value'),
  };
}
