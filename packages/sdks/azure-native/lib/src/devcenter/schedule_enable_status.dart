import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether or not this scheduled task is enabled.
enum ScheduleEnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ScheduleEnableStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ScheduleEnableStatus value: $value'),
  };
}
