import 'package:pulumi/pulumi.dart' as pulumi;

/// The connection mode for this connection.
enum VirtualNetworkGatewayConnectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueResponderOnly("ResponderOnly"),
  valueInitiatorOnly("InitiatorOnly");

  static VirtualNetworkGatewayConnectionMode fromValue(String value) =>
      switch (value) {
        "Default" => .valueDefault,
        "ResponderOnly" => .valueResponderOnly,
        "InitiatorOnly" => .valueInitiatorOnly,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkGatewayConnectionMode value: $value',
        ),
      };
}
