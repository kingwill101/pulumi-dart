import 'package:pulumi/pulumi.dart' as pulumi;

/// Monitored Address Family.
enum BmpMonitoredAddressFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4Unicast("ipv4Unicast"),
  ipv6Unicast("ipv6Unicast"),
  vpnIpv4("vpnIpv4"),
  vpnIpv6("vpnIpv6"),
  all("All");

  static BmpMonitoredAddressFamily fromValue(String value) => switch (value) {
    "ipv4Unicast" => .ipv4Unicast,
    "ipv6Unicast" => .ipv6Unicast,
    "vpnIpv4" => .vpnIpv4,
    "vpnIpv6" => .vpnIpv6,
    "All" => .all,
    _ => throw ArgumentError('Unknown BmpMonitoredAddressFamily value: $value'),
  };
}
