import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the schedule for generating inventory results.
enum InventoryConfigurationScheduleFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  daily("Daily"),
  weekly("Weekly");

  static InventoryConfigurationScheduleFrequency fromValue(String value) =>
      switch (value) {
        "Daily" => .daily,
        "Weekly" => .weekly,
        _ => throw ArgumentError(
          'Unknown InventoryConfigurationScheduleFrequency value: $value',
        ),
      };
}
