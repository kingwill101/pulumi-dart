import 'package:pulumi/pulumi.dart' as pulumi;

/// The content type of a source control path.
enum ContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  analyticsRule("AnalyticsRule"),
  automationRule("AutomationRule"),
  huntingQuery("HuntingQuery"),
  parser("Parser"),
  playbook("Playbook"),
  workbook("Workbook");

  static ContentType fromValue(String value) => switch (value) {
    "AnalyticsRule" => .analyticsRule,
    "AutomationRule" => .automationRule,
    "HuntingQuery" => .huntingQuery,
    "Parser" => .parser,
    "Playbook" => .playbook,
    "Workbook" => .workbook,
    _ => throw ArgumentError('Unknown ContentType value: $value'),
  };
}
