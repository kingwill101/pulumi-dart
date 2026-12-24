import 'package:pulumi/pulumi.dart' as pulumi;

/// VPN client protocol enabled for the virtual network gateway.
enum VpnClientProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIkeV2("IkeV2"),
  valueSSTP("SSTP"),
  valueOpenVPN("OpenVPN");

  static VpnClientProtocol fromValue(String value) => switch (value) {
    "IkeV2" => .valueIkeV2,
    "SSTP" => .valueSSTP,
    "OpenVPN" => .valueOpenVPN,
    _ => throw ArgumentError('Unknown VpnClientProtocol value: $value'),
  };
}
