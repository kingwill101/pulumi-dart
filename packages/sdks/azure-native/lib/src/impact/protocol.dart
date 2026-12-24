import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol used for the connection
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("TCP"),
  uDP("UDP"),
  hTTP("HTTP"),
  hTTPS("HTTPS"),
  rDP("RDP"),
  fTP("FTP"),
  sSH("SSH"),
  other("Other");

  static Protocol fromValue(String value) => switch (value) {
    "TCP" => .tCP,
    "UDP" => .uDP,
    "HTTP" => .hTTP,
    "HTTPS" => .hTTPS,
    "RDP" => .rDP,
    "FTP" => .fTP,
    "SSH" => .sSH,
    "Other" => .other,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
