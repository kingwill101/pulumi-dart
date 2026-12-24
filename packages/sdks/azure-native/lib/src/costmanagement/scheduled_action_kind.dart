import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the scheduled action.
enum ScheduledActionKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  email("Email"),
  insightAlert("InsightAlert");

  static ScheduledActionKind fromValue(String value) => switch (value) {
    "Email" => .email,
    "InsightAlert" => .insightAlert,
    _ => throw ArgumentError('Unknown ScheduledActionKind value: $value'),
  };
}
