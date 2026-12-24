import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol of routed Azure Spring Apps applications.
enum GatewayRouteConfigProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHTTP("HTTP"),
  valueHTTPS("HTTPS");

  static GatewayRouteConfigProtocol fromValue(String value) => switch (value) {
    "HTTP" => .valueHTTP,
    "HTTPS" => .valueHTTPS,
    _ => throw ArgumentError(
      'Unknown GatewayRouteConfigProtocol value: $value',
    ),
  };
}
