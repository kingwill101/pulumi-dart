import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol type of the port.
enum TransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tcp("Tcp"),
  udp("Udp");

  static TransportProtocol fromValue(String value) => switch (value) {
    "Tcp" => .tcp,
    "Udp" => .udp,
    _ => throw ArgumentError('Unknown TransportProtocol value: $value'),
  };
}
