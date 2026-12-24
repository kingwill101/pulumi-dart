import 'package:pulumi/pulumi.dart' as pulumi;

enum AutomationRulePropertyChangedConditionSupportedPropertyType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueIncidentSeverity("IncidentSeverity"),
  valueIncidentStatus("IncidentStatus"),
  valueIncidentOwner("IncidentOwner");

  static AutomationRulePropertyChangedConditionSupportedPropertyType fromValue(
    String value,
  ) => switch (value) {
    "IncidentSeverity" => .valueIncidentSeverity,
    "IncidentStatus" => .valueIncidentStatus,
    "IncidentOwner" => .valueIncidentOwner,
    _ => throw ArgumentError(
      'Unknown AutomationRulePropertyChangedConditionSupportedPropertyType value: $value',
    ),
  };
}
