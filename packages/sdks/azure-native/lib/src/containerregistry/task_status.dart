import 'package:pulumi/pulumi.dart' as pulumi;

/// The current status of task.
enum TaskStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static TaskStatus fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown TaskStatus value: $value'),
  };
}
