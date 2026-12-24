import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides the ingress settings for this Service. On output, returns the currently observed ingress settings, or INGRESS_TRAFFIC_UNSPECIFIED if no revision is active.
enum ServiceIngress(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ingressTrafficUnspecified("INGRESS_TRAFFIC_UNSPECIFIED"),
  ingressTrafficAll("INGRESS_TRAFFIC_ALL"),
  ingressTrafficInternalOnly("INGRESS_TRAFFIC_INTERNAL_ONLY"),
  ingressTrafficInternalLoadBalancer("INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER");

  static ServiceIngress fromValue(String value) => switch (value) {
    "INGRESS_TRAFFIC_UNSPECIFIED" => .ingressTrafficUnspecified,
    "INGRESS_TRAFFIC_ALL" => .ingressTrafficAll,
    "INGRESS_TRAFFIC_INTERNAL_ONLY" => .ingressTrafficInternalOnly,
    "INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER" =>
      .ingressTrafficInternalLoadBalancer,
    _ => throw ArgumentError('Unknown ServiceIngress value: $value'),
  };
}
