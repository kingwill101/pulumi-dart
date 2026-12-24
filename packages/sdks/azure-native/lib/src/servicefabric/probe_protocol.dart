import 'package:pulumi/pulumi.dart' as pulumi;

/// the reference to the load balancer probe used by the load balancing rule.
enum ProbeProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTcp("tcp"),
  valueHttp("http"),
  valueHttps("https");

  static ProbeProtocol fromValue(String value) => switch (value) {
    "tcp" => .valueTcp,
    "http" => .valueHttp,
    "https" => .valueHttps,
    _ => throw ArgumentError('Unknown ProbeProtocol value: $value'),
  };
}
