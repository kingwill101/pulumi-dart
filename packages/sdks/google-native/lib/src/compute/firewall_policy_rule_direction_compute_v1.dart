import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction in which this rule applies.
enum FirewallPolicyRuleDirectionComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egress("EGRESS"),
  ingress("INGRESS");

  static FirewallPolicyRuleDirectionComputeV1 fromValue(String value) =>
      switch (value) {
        "EGRESS" => .egress,
        "INGRESS" => .ingress,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleDirectionComputeV1 value: $value',
        ),
      };
}
