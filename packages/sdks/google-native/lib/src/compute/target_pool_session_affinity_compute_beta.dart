import 'package:pulumi/pulumi.dart' as pulumi;

/// Session affinity option, must be one of the following values: NONE: Connections from the same client IP may go to any instance in the pool. CLIENT_IP: Connections from the same client IP will go to the same instance in the pool while that instance remains healthy. CLIENT_IP_PROTO: Connections from the same client IP with the same IP protocol will go to the same instance in the pool while that instance remains healthy.
enum TargetPoolSessionAffinityComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clientIp("CLIENT_IP"),
  clientIpNoDestination("CLIENT_IP_NO_DESTINATION"),
  clientIpPortProto("CLIENT_IP_PORT_PROTO"),
  clientIpProto("CLIENT_IP_PROTO"),
  generatedCookie("GENERATED_COOKIE"),
  headerField("HEADER_FIELD"),
  httpCookie("HTTP_COOKIE"),
  none("NONE");

  static TargetPoolSessionAffinityComputeBeta fromValue(String value) =>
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
          'Unknown TargetPoolSessionAffinityComputeBeta value: $value',
        ),
      };
}
