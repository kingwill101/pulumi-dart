import 'package:pulumi/pulumi.dart' as pulumi;

/// Network protocol this rule applies to.
enum NsgProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueHttps("https"),
  valueTcp("tcp"),
  valueUdp("udp"),
  valueIcmp("icmp"),
  valueAh("ah"),
  valueEsp("esp");

  static NsgProtocol fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "https" => .valueHttps,
    "tcp" => .valueTcp,
    "udp" => .valueUdp,
    "icmp" => .valueIcmp,
    "ah" => .valueAh,
    "esp" => .valueEsp,
    _ => throw ArgumentError('Unknown NsgProtocol value: $value'),
  };
}
