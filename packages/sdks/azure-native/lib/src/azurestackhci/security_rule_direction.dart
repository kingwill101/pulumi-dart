import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction of the rule. The direction specifies if rule will be evaluated on incoming or outgoing traffic.
enum SecurityRuleDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inbound("Inbound"),
  outbound("Outbound");

  static SecurityRuleDirection fromValue(String value) => switch (value) {
    "Inbound" => .inbound,
    "Outbound" => .outbound,
    _ => throw ArgumentError('Unknown SecurityRuleDirection value: $value'),
  };
}
