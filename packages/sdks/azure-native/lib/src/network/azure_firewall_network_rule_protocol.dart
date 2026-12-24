import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of a Network Rule resource.
enum AzureFirewallNetworkRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP"),
  valueAny("Any"),
  valueICMP("ICMP");

  static AzureFirewallNetworkRuleProtocol fromValue(String value) =>
      switch (value) {
        "TCP" => .valueTCP,
        "UDP" => .valueUDP,
        "Any" => .valueAny,
        "ICMP" => .valueICMP,
        _ => throw ArgumentError(
          'Unknown AzureFirewallNetworkRuleProtocol value: $value',
        ),
      };
}
