import 'package:pulumi/pulumi.dart' as pulumi;

/// VPN protocol enabled for the VpnServerConfiguration.
enum VpnGatewayTunnelingProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIkeV2("IkeV2"),
  valueOpenVPN("OpenVPN");

  static VpnGatewayTunnelingProtocol fromValue(String value) => switch (value) {
    "IkeV2" => .valueIkeV2,
    "OpenVPN" => .valueOpenVPN,
    _ => throw ArgumentError(
      'Unknown VpnGatewayTunnelingProtocol value: $value',
    ),
  };
}
