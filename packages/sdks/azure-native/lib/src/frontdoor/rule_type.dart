import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes type of rule.
enum RuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  matchRule("MatchRule"),
  rateLimitRule("RateLimitRule");

  static RuleType fromValue(String value) => switch (value) {
    "MatchRule" => .matchRule,
    "RateLimitRule" => .rateLimitRule,
    _ => throw ArgumentError('Unknown RuleType value: $value'),
  };
}
