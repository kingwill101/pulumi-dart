import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the load balancer to health check.
enum RRSetRoutingPolicyLoadBalancerTargetIpProtocol(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  undefined("undefined"),
  tcp("tcp"),
  udp("udp");

  static RRSetRoutingPolicyLoadBalancerTargetIpProtocol fromValue(
    String value,
  ) => switch (value) {
    "undefined" => .undefined,
    "tcp" => .tcp,
    "udp" => .udp,
    _ => throw ArgumentError(
      'Unknown RRSetRoutingPolicyLoadBalancerTargetIpProtocol value: $value',
    ),
  };
}
