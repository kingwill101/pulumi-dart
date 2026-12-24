import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The frequency unit of this recurring schedule.
enum RecurringScheduleFrequencyOsconfigV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  frequencyUnspecified("FREQUENCY_UNSPECIFIED"),
  weekly("WEEKLY"),
  monthly("MONTHLY"),
  daily("DAILY");

  static RecurringScheduleFrequencyOsconfigV1beta fromValue(String value) =>
      switch (value) {
        "FREQUENCY_UNSPECIFIED" => .frequencyUnspecified,
        "WEEKLY" => .weekly,
        "MONTHLY" => .monthly,
        "DAILY" => .daily,
        _ => throw ArgumentError(
          'Unknown RecurringScheduleFrequencyOsconfigV1beta value: $value',
        ),
      };
}
