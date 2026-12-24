import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The protocol used by this TargetServer.
enum TargetServerProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protocolUnspecified("PROTOCOL_UNSPECIFIED"),
  http("HTTP"),
  http2("HTTP2"),
  grpcTarget("GRPC_TARGET"),
  grpc("GRPC"),
  externalCallout("EXTERNAL_CALLOUT");

  static TargetServerProtocol fromValue(String value) => switch (value) {
    "PROTOCOL_UNSPECIFIED" => .protocolUnspecified,
    "HTTP" => .http,
    "HTTP2" => .http2,
    "GRPC_TARGET" => .grpcTarget,
    "GRPC" => .grpc,
    "EXTERNAL_CALLOUT" => .externalCallout,
    _ => throw ArgumentError('Unknown TargetServerProtocol value: $value'),
  };
}
