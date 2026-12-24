import 'package:pulumi/pulumi.dart' as pulumi;

/// Incoming Traffic Policy
enum IncomingTrafficPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allowAllTraffic("AllowAllTraffic"),
  allowVirtualNetworksOnly("AllowVirtualNetworksOnly");

  static IncomingTrafficPolicy fromValue(String value) => switch (value) {
    "AllowAllTraffic" => .allowAllTraffic,
    "AllowVirtualNetworksOnly" => .allowVirtualNetworksOnly,
    _ => throw ArgumentError('Unknown IncomingTrafficPolicy value: $value'),
  };
}
