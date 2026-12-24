import 'package:pulumi/pulumi.dart' as pulumi;

enum TaskDefinitionPortMappingAppProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http("http"),
  http2("http2"),
  grpc("grpc");

  static TaskDefinitionPortMappingAppProtocol fromValue(String value) =>
      switch (value) {
        "http" => .http,
        "http2" => .http2,
        "grpc" => .grpc,
        _ => throw ArgumentError(
          'Unknown TaskDefinitionPortMappingAppProtocol value: $value',
        ),
      };
}
