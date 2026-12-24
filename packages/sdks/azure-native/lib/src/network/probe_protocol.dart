import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the end point. If 'Tcp' is specified, a received ACK is required for the probe to be successful. If 'Http' or 'Https' is specified, a 200 OK response from the specifies URI is required for the probe to be successful.
enum ProbeProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueTcp("Tcp"),
  valueHttps("Https");

  static ProbeProtocol fromValue(String value) => switch (value) {
    "Http" => .valueHttp,
    "Tcp" => .valueTcp,
    "Https" => .valueHttps,
    _ => throw ArgumentError('Unknown ProbeProtocol value: $value'),
  };
}
