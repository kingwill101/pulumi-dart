import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required]
enum TriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recurrence("Recurrence"),
  cron("Cron");

  static TriggerType fromValue(String value) => switch (value) {
    "Recurrence" => .recurrence,
    "Cron" => .cron,
    _ => throw ArgumentError('Unknown TriggerType value: $value'),
  };
}
