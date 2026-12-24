import 'package:pulumi/pulumi.dart' as pulumi;

enum ApplicationProtocolVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hTTP1("HTTP1"),
  hTTP2("HTTP2"),
  gRPC("GRPC");

  static ApplicationProtocolVersion fromValue(String value) => switch (value) {
    "HTTP1" => .hTTP1,
    "HTTP2" => .hTTP2,
    "GRPC" => .gRPC,
    _ => throw ArgumentError(
      'Unknown ApplicationProtocolVersion value: $value',
    ),
  };
}
