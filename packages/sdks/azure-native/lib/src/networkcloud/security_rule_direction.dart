import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction of allowed network traffic based on the rule.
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
