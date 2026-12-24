import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction in which this rule applies. This field may only be specified when versioned_expr is set to FIREWALL.
enum SecurityPolicyRuleDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egress("EGRESS"),
  ingress("INGRESS");

  static SecurityPolicyRuleDirection fromValue(String value) => switch (value) {
    "EGRESS" => .egress,
    "INGRESS" => .ingress,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRuleDirection value: $value',
    ),
  };
}
