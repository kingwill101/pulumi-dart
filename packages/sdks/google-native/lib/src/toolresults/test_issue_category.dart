import 'package:pulumi/pulumi.dart' as pulumi;

/// Category of issue. Required.
enum TestIssueCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedCategory("unspecifiedCategory"),
  common("common"),
  robo("robo");

  static TestIssueCategory fromValue(String value) => switch (value) {
    "unspecifiedCategory" => .unspecifiedCategory,
    "common" => .common,
    "robo" => .robo,
    _ => throw ArgumentError('Unknown TestIssueCategory value: $value'),
  };
}
