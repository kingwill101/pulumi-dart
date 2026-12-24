import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of a notification. Represents how long the notification will be silent after triggering an alert for a threshold breach. If not specified, the frequency will be set by default based on the timeGrain (Weekly when timeGrain: Last7Days, Monthly when timeGrain: Last30Days).
///
/// Supported for CategoryType(s): ReservationUtilization.
enum Frequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  daily("Daily"),
  weekly("Weekly"),
  monthly("Monthly");

  static Frequency fromValue(String value) => switch (value) {
    "Daily" => .daily,
    "Weekly" => .weekly,
    "Monthly" => .monthly,
    _ => throw ArgumentError('Unknown Frequency value: $value'),
  };
}
