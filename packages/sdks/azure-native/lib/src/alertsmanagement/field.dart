import 'package:pulumi/pulumi.dart' as pulumi;

/// Field for a given condition.
enum Field(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  severity("Severity"),
  monitorService("MonitorService"),
  monitorCondition("MonitorCondition"),
  signalType("SignalType"),
  targetResourceType("TargetResourceType"),
  targetResource("TargetResource"),
  targetResourceGroup("TargetResourceGroup"),
  alertRuleId("AlertRuleId"),
  alertRuleName("AlertRuleName"),
  description("Description"),
  alertContext("AlertContext");

  static Field fromValue(String value) => switch (value) {
    "Severity" => .severity,
    "MonitorService" => .monitorService,
    "MonitorCondition" => .monitorCondition,
    "SignalType" => .signalType,
    "TargetResourceType" => .targetResourceType,
    "TargetResource" => .targetResource,
    "TargetResourceGroup" => .targetResourceGroup,
    "AlertRuleId" => .alertRuleId,
    "AlertRuleName" => .alertRuleName,
    "Description" => .description,
    "AlertContext" => .alertContext,
    _ => throw ArgumentError('Unknown Field value: $value'),
  };
}
