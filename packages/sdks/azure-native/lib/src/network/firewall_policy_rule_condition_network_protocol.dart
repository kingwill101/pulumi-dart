import 'package:pulumi/pulumi.dart' as pulumi;

/// The Network protocol of a Rule condition.
enum FirewallPolicyRuleConditionNetworkProtocol(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP"),
  valueAny("Any"),
  valueICMP("ICMP");

  static FirewallPolicyRuleConditionNetworkProtocol fromValue(String value) =>
      switch (value) {
        "TCP" => .valueTCP,
        "UDP" => .valueUDP,
        "Any" => .valueAny,
        "ICMP" => .valueICMP,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleConditionNetworkProtocol value: $value',
        ),
      };
}
