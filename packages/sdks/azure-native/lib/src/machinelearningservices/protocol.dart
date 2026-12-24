import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol over which communication will happen over this endpoint
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tcp("tcp"),
  udp("udp"),
  http("http");

  static Protocol fromValue(String value) => switch (value) {
    "tcp" => .tcp,
    "udp" => .udp,
    "http" => .http,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
