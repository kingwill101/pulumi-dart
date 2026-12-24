import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Protocol that the rule must load-balance
enum LoadBalancerRuleTransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("Tcp"),
  uDP("Udp"),
  all("All");

  static LoadBalancerRuleTransportProtocol fromValue(String value) =>
      switch (value) {
        "Tcp" => .tCP,
        "Udp" => .uDP,
        "All" => .all,
        _ => throw ArgumentError(
          'Unknown LoadBalancerRuleTransportProtocol value: $value',
        ),
      };
}
