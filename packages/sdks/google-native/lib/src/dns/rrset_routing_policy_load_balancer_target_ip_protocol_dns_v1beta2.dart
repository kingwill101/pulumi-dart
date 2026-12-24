import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the load balancer to health check.
enum RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  undefined("undefined"),
  tcp("tcp"),
  udp("udp");

  static RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "undefined" => .undefined,
    "tcp" => .tcp,
    "udp" => .udp,
    _ => throw ArgumentError(
      'Unknown RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2 value: $value',
    ),
  };
}
