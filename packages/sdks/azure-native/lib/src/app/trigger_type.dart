import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger type of the job
enum TriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSchedule("Schedule"),
  valueEvent("Event"),
  valueManual("Manual");

  static TriggerType fromValue(String value) => switch (value) {
    "Schedule" => .valueSchedule,
    "Event" => .valueEvent,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown TriggerType value: $value'),
  };
}
