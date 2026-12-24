import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The schedule trigger type.
enum ComputeTriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recurrence("Recurrence"),
  cron("Cron");

  static ComputeTriggerType fromValue(String value) => switch (value) {
    "Recurrence" => .recurrence,
    "Cron" => .cron,
    _ => throw ArgumentError('Unknown ComputeTriggerType value: $value'),
  };
}
