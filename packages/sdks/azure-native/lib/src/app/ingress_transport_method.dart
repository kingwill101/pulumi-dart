import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingress transport protocol
enum IngressTransportMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuto("auto"),
  valueHttp("http"),
  valueHttp2("http2"),
  valueTcp("tcp");

  static IngressTransportMethod fromValue(String value) => switch (value) {
    "auto" => .valueAuto,
    "http" => .valueHttp,
    "http2" => .valueHttp2,
    "tcp" => .valueTcp,
    _ => throw ArgumentError('Unknown IngressTransportMethod value: $value'),
  };
}
