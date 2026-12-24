import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of session affinity to use. The default is NONE. Only NONE and HEADER_FIELD are supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true. For more details, see: [Session Affinity](https://cloud.google.com/load-balancing/docs/backend-service#session_affinity).
enum RegionBackendServiceSessionAffinityComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  clientIp("CLIENT_IP"),
  clientIpNoDestination("CLIENT_IP_NO_DESTINATION"),
  clientIpPortProto("CLIENT_IP_PORT_PROTO"),
  clientIpProto("CLIENT_IP_PROTO"),
  generatedCookie("GENERATED_COOKIE"),
  headerField("HEADER_FIELD"),
  httpCookie("HTTP_COOKIE"),
  none("NONE");

  static RegionBackendServiceSessionAffinityComputeV1 fromValue(String value) =>
      switch (value) {
        "CLIENT_IP" => .clientIp,
        "CLIENT_IP_NO_DESTINATION" => .clientIpNoDestination,
        "CLIENT_IP_PORT_PROTO" => .clientIpPortProto,
        "CLIENT_IP_PROTO" => .clientIpProto,
        "GENERATED_COOKIE" => .generatedCookie,
        "HEADER_FIELD" => .headerField,
        "HTTP_COOKIE" => .httpCookie,
        "NONE" => .none,
        _ => throw ArgumentError(
          'Unknown RegionBackendServiceSessionAffinityComputeV1 value: $value',
        ),
      };
}
