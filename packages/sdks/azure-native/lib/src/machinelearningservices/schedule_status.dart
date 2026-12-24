import 'package:pulumi/pulumi.dart' as pulumi;

/// Is the schedule enabled or disabled?
enum ScheduleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ScheduleStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ScheduleStatus value: $value'),
  };
}
