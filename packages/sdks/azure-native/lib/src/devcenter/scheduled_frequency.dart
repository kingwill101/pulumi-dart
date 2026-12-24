import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency of this scheduled task.
enum ScheduledFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily");

  static ScheduledFrequency fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    _ => throw ArgumentError('Unknown ScheduledFrequency value: $value'),
  };
}
