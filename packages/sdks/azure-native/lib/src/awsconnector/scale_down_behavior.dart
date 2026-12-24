import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ScaleDownBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tERMINATEATINSTANCEHOUR("TERMINATE_AT_INSTANCE_HOUR"),
  tERMINATEATTASKCOMPLETION("TERMINATE_AT_TASK_COMPLETION");

  static ScaleDownBehavior fromValue(String value) => switch (value) {
    "TERMINATE_AT_INSTANCE_HOUR" => .tERMINATEATINSTANCEHOUR,
    "TERMINATE_AT_TASK_COMPLETION" => .tERMINATEATTASKCOMPLETION,
    _ => throw ArgumentError('Unknown ScaleDownBehavior value: $value'),
  };
}
