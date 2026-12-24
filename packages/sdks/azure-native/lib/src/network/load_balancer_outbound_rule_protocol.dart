import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol for the outbound rule in load balancer.
enum LoadBalancerOutboundRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTcp("Tcp"),
  valueUdp("Udp"),
  valueAll("All");

  static LoadBalancerOutboundRuleProtocol fromValue(String value) =>
      switch (value) {
        "Tcp" => .valueTcp,
        "Udp" => .valueUdp,
        "All" => .valueAll,
        _ => throw ArgumentError(
          'Unknown LoadBalancerOutboundRuleProtocol value: $value',
        ),
      };
}
