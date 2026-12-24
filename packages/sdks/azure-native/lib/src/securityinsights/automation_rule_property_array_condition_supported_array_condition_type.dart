import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an array condition evaluation type.
enum AutomationRulePropertyArrayConditionSupportedArrayConditionType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueAnyItem("AnyItem");

  static AutomationRulePropertyArrayConditionSupportedArrayConditionType
  fromValue(String value) => switch (value) {
    "AnyItem" => .valueAnyItem,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyArrayConditionSupportedArrayConditionType value: $value',
    ),
  };
}
