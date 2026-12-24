import 'package:pulumi/pulumi.dart' as pulumi;

/// How ingress should communicate with this app backend service.
enum BackendProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGRPC("GRPC"),
  valueDefault("Default");

  static BackendProtocol fromValue(String value) => switch (value) {
    "GRPC" => .valueGRPC,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown BackendProtocol value: $value'),
  };
}
