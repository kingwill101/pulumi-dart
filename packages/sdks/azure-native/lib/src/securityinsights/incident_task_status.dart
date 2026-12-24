import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the task
enum IncidentTaskStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNew("New"),
  valueCompleted("Completed");

  static IncidentTaskStatus fromValue(String value) => switch (value) {
    "New" => .valueNew,
    "Completed" => .valueCompleted,
    _ => throw ArgumentError('Unknown IncidentTaskStatus value: $value'),
  };
}
