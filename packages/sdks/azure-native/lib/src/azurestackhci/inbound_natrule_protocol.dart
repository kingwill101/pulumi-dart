import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol for the NAT rule
enum InboundNATRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("Tcp"),
  uDP("Udp");

  static InboundNATRuleProtocol fromValue(String value) => switch (value) {
    "Tcp" => .tCP,
    "Udp" => .uDP,
    _ => throw ArgumentError('Unknown InboundNATRuleProtocol value: $value'),
  };
}
