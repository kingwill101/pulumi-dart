import 'package:pulumi/pulumi.dart' as pulumi;

/// The rule type of the rule.
enum RouteFilterRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCommunity("Community");

  static RouteFilterRuleType fromValue(String value) => switch (value) {
    "Community" => .valueCommunity,
    _ => throw ArgumentError('Unknown RouteFilterRuleType value: $value'),
  };
}
