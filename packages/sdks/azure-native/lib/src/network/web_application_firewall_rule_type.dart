import 'package:pulumi/pulumi.dart' as pulumi;

/// The rule type.
enum WebApplicationFirewallRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMatchRule("MatchRule"),
  valueRateLimitRule("RateLimitRule"),
  valueInvalid("Invalid");

  static WebApplicationFirewallRuleType fromValue(String value) =>
      switch (value) {
        "MatchRule" => .valueMatchRule,
        "RateLimitRule" => .valueRateLimitRule,
        "Invalid" => .valueInvalid,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallRuleType value: $value',
        ),
      };
}
