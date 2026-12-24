import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an array condition evaluated array type.
enum AutomationRulePropertyArrayConditionSupportedArrayType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueCustomDetails("CustomDetails"),
  valueCustomDetailValues("CustomDetailValues");

  static AutomationRulePropertyArrayConditionSupportedArrayType fromValue(
    String value,
  ) => switch (value) {
    "CustomDetails" => .valueCustomDetails,
    "CustomDetailValues" => .valueCustomDetailValues,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyArrayConditionSupportedArrayType value: $value',
    ),
  };
}
