import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol associated with the port.
enum ContainerGroupNetworkProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP");

  static ContainerGroupNetworkProtocol fromValue(String value) =>
      switch (value) {
        "TCP" => .valueTCP,
        "UDP" => .valueUDP,
        _ => throw ArgumentError(
          'Unknown ContainerGroupNetworkProtocol value: $value',
        ),
      };
}
