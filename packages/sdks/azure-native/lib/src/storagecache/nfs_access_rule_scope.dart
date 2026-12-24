import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope for this rule. The scope and filter determine which clients match the rule.
enum NfsAccessRuleScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("default"),
  valueNetwork("network"),
  valueHost("host");

  static NfsAccessRuleScope fromValue(String value) => switch (value) {
    "default" => .valueDefault,
    "network" => .valueNetwork,
    "host" => .valueHost,
    _ => throw ArgumentError('Unknown NfsAccessRuleScope value: $value'),
  };
}
