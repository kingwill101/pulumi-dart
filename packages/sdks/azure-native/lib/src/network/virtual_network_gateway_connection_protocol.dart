import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection protocol used for this connection.
enum VirtualNetworkGatewayConnectionProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIKEv2("IKEv2"),
  valueIKEv1("IKEv1");

  static VirtualNetworkGatewayConnectionProtocol fromValue(String value) =>
      switch (value) {
        "IKEv2" => .valueIKEv2,
        "IKEv1" => .valueIKEv1,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkGatewayConnectionProtocol value: $value',
        ),
      };
}
