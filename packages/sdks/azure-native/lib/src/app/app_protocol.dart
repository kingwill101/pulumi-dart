import 'package:pulumi/pulumi.dart' as pulumi;

/// Tells Dapr which protocol your application is using. Valid options are http and grpc. Default is http
enum AppProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueGrpc("grpc");

  static AppProtocol fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "grpc" => .valueGrpc,
    _ => throw ArgumentError('Unknown AppProtocol value: $value'),
  };
}
