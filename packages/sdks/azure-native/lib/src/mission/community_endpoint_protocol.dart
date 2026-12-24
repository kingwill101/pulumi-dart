import 'package:pulumi/pulumi.dart' as pulumi;

/// Community Endpoint Protocol Enum
enum CommunityEndpointProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aNY("ANY"),
  tCP("TCP"),
  uDP("UDP"),
  iCMP("ICMP"),
  eSP("ESP"),
  aH("AH"),
  hTTPS("HTTPS"),
  hTTP("HTTP");

  static CommunityEndpointProtocol fromValue(String value) => switch (value) {
    "ANY" => .aNY,
    "TCP" => .tCP,
    "UDP" => .uDP,
    "ICMP" => .iCMP,
    "ESP" => .eSP,
    "AH" => .aH,
    "HTTPS" => .hTTPS,
    "HTTP" => .hTTP,
    _ => throw ArgumentError('Unknown CommunityEndpointProtocol value: $value'),
  };
}
