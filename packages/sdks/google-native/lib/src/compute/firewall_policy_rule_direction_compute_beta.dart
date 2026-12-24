import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction in which this rule applies.
enum FirewallPolicyRuleDirectionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egress("EGRESS"),
  ingress("INGRESS");

  static FirewallPolicyRuleDirectionComputeBeta fromValue(String value) =>
      switch (value) {
        "EGRESS" => .egress,
        "INGRESS" => .ingress,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleDirectionComputeBeta value: $value',
        ),
      };
}
