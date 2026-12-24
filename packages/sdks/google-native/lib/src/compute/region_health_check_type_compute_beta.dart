import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of the healthCheck, either TCP, SSL, HTTP, HTTPS, HTTP2 or GRPC. Exactly one of the protocol-specific health check fields must be specified, which must match type field.
enum RegionHealthCheckTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  grpc("GRPC"),
  http("HTTP"),
  http2("HTTP2"),
  https("HTTPS"),
  invalid("INVALID"),
  ssl("SSL"),
  tcp("TCP");

  static RegionHealthCheckTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "GRPC" => .grpc,
        "HTTP" => .http,
        "HTTP2" => .http2,
        "HTTPS" => .https,
        "INVALID" => .invalid,
        "SSL" => .ssl,
        "TCP" => .tcp,
        _ => throw ArgumentError(
          'Unknown RegionHealthCheckTypeComputeBeta value: $value',
        ),
      };
}
