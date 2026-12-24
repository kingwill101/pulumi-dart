import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the rule
enum RuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notActive("NotActive"),
  active("Active"),
  processing("Processing");

  static RuleStatus fromValue(String value) => switch (value) {
    "NotActive" => .notActive,
    "Active" => .active,
    "Processing" => .processing,
    _ => throw ArgumentError('Unknown RuleStatus value: $value'),
  };
}
