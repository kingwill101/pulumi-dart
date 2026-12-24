import 'package:pulumi/pulumi.dart' as pulumi;

/// Network protocol this rule applies to.
enum SecurityRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTcp("Tcp"),
  valueUdp("Udp"),
  valueIcmp("Icmp"),
  valueEsp("Esp"),
  value("*"),
  valueAh("Ah");

  static SecurityRuleProtocol fromValue(String value) => switch (value) {
    "Tcp" => .valueTcp,
    "Udp" => .valueUdp,
    "Icmp" => .valueIcmp,
    "Esp" => .valueEsp,
    "*" => .value,
    "Ah" => .valueAh,
    _ => throw ArgumentError('Unknown SecurityRuleProtocol value: $value'),
  };
}
