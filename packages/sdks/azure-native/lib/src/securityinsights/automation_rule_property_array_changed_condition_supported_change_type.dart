import 'package:pulumi/pulumi.dart' as pulumi;

enum AutomationRulePropertyArrayChangedConditionSupportedChangeType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueAdded("Added");

  static AutomationRulePropertyArrayChangedConditionSupportedChangeType
  fromValue(String value) => switch (value) {
    "Added" => .valueAdded,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyArrayChangedConditionSupportedChangeType value: $value',
    ),
  };
}
