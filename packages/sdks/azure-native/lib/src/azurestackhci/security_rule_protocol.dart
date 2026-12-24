import 'package:pulumi/pulumi.dart' as pulumi;

/// Network protocol this rule applies to.
enum SecurityRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tcp("Tcp"),
  udp("Udp"),
  icmp("Icmp"),
  asterisk("*");

  static SecurityRuleProtocol fromValue(String value) => switch (value) {
    "Tcp" => .tcp,
    "Udp" => .udp,
    "Icmp" => .icmp,
    "*" => .asterisk,
    _ => throw ArgumentError('Unknown SecurityRuleProtocol value: $value'),
  };
}
