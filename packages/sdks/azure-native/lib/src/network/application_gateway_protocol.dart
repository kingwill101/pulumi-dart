import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol used for the probe.
enum ApplicationGatewayProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueHttps("Https"),
  valueTcp("Tcp"),
  valueTls("Tls");

  static ApplicationGatewayProtocol fromValue(String value) => switch (value) {
    "Http" => .valueHttp,
    "Https" => .valueHttps,
    "Tcp" => .valueTcp,
    "Tls" => .valueTls,
    _ => throw ArgumentError(
      'Unknown ApplicationGatewayProtocol value: $value',
    ),
  };
}
