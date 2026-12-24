import 'package:pulumi/pulumi.dart' as pulumi;

enum PortMappingAppProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hTTP("http"),
  hTTP2("http2"),
  gRPC("grpc");

  static PortMappingAppProtocol fromValue(String value) => switch (value) {
    "http" => .hTTP,
    "http2" => .hTTP2,
    "grpc" => .gRPC,
    _ => throw ArgumentError('Unknown PortMappingAppProtocol value: $value'),
  };
}
