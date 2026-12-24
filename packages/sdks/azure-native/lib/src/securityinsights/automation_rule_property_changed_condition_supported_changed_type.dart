import 'package:pulumi/pulumi.dart' as pulumi;

enum AutomationRulePropertyChangedConditionSupportedChangedType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueChangedFrom("ChangedFrom"),
  valueChangedTo("ChangedTo");

  static AutomationRulePropertyChangedConditionSupportedChangedType fromValue(
    String value,
  ) => switch (value) {
    "ChangedFrom" => .valueChangedFrom,
    "ChangedTo" => .valueChangedTo,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyChangedConditionSupportedChangedType value: $value',
    ),
  };
}
