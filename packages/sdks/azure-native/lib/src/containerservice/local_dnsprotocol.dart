import 'package:pulumi/pulumi.dart' as pulumi;

/// Enforce TCP or prefer UDP protocol for connections from localDNS to upstream DNS server.
enum LocalDNSProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePreferUDP("PreferUDP"),
  valueForceTCP("ForceTCP");

  static LocalDNSProtocol fromValue(String value) => switch (value) {
    "PreferUDP" => .valuePreferUDP,
    "ForceTCP" => .valueForceTCP,
    _ => throw ArgumentError('Unknown LocalDNSProtocol value: $value'),
  };
}
