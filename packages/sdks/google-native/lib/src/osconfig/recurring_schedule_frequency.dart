import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The frequency unit of this recurring schedule.
enum RecurringScheduleFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  frequencyUnspecified("FREQUENCY_UNSPECIFIED"),
  weekly("WEEKLY"),
  monthly("MONTHLY"),
  daily("DAILY");

  static RecurringScheduleFrequency fromValue(String value) => switch (value) {
    "FREQUENCY_UNSPECIFIED" => .frequencyUnspecified,
    "WEEKLY" => .weekly,
    "MONTHLY" => .monthly,
    "DAILY" => .daily,
    _ => throw ArgumentError(
      'Unknown RecurringScheduleFrequency value: $value',
    ),
  };
}
