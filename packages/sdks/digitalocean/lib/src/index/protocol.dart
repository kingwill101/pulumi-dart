import 'package:pulumi/pulumi.dart' as pulumi;

enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("tcp"),
  uDP("udp"),
  iCMP("icmp"),
  hTTP("http"),
  hTTPS("https");

  static Protocol fromValue(String value) => switch (value) {
    "tcp" => .tCP,
    "udp" => .uDP,
    "icmp" => .iCMP,
    "http" => .hTTP,
    "https" => .hTTPS,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
