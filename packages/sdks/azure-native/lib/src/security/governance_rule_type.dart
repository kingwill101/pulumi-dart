import 'package:pulumi/pulumi.dart' as pulumi;

/// The rule type of the governance rule, defines the source of the rule e.g. Integrated
enum GovernanceRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  integrated("Integrated"),
  serviceNow("ServiceNow");

  static GovernanceRuleType fromValue(String value) => switch (value) {
    "Integrated" => .integrated,
    "ServiceNow" => .serviceNow,
    _ => throw ArgumentError('Unknown GovernanceRuleType value: $value'),
  };
}
