import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol this BackendService uses to communicate with backends. Possible values are HTTP, HTTPS, HTTP2, TCP, SSL, UDP or GRPC. depending on the chosen load balancer or Traffic Director configuration. Refer to the documentation for the load balancers or for Traffic Director for more information. Must be set to GRPC when the backend service is referenced by a URL map that is bound to target gRPC proxy.
enum RegionBackendServiceProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("ALL"),
  grpc("GRPC"),
  http("HTTP"),
  http2("HTTP2"),
  https("HTTPS"),
  ssl("SSL"),
  tcp("TCP"),
  udp("UDP"),
  unspecified("UNSPECIFIED");

  static RegionBackendServiceProtocol fromValue(String value) =>
      switch (value) {
        "ALL" => .all,
        "GRPC" => .grpc,
        "HTTP" => .http,
        "HTTP2" => .http2,
        "HTTPS" => .https,
        "SSL" => .ssl,
        "TCP" => .tcp,
        "UDP" => .udp,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown RegionBackendServiceProtocol value: $value',
        ),
      };
}
