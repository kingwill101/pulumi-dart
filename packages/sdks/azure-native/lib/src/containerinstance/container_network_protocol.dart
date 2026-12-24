import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol associated with the port.
enum ContainerNetworkProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP");

  static ContainerNetworkProtocol fromValue(String value) => switch (value) {
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    _ => throw ArgumentError('Unknown ContainerNetworkProtocol value: $value'),
  };
}
