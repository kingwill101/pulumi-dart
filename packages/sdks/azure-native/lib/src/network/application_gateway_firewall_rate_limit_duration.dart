import 'package:pulumi/pulumi.dart' as pulumi;

/// Duration over which Rate Limit policy will be applied. Applies only when ruleType is RateLimitRule.
enum ApplicationGatewayFirewallRateLimitDuration(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueOneMin("OneMin"),
  valueFiveMins("FiveMins");

  static ApplicationGatewayFirewallRateLimitDuration fromValue(String value) =>
      switch (value) {
        "OneMin" => .valueOneMin,
        "FiveMins" => .valueFiveMins,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayFirewallRateLimitDuration value: $value',
        ),
      };
}
