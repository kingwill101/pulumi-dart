import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger Kind.
enum TriggerEventType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFileEvent("FileEvent"),
  valuePeriodicTimerEvent("PeriodicTimerEvent");

  static TriggerEventType fromValue(String value) => switch (value) {
    "FileEvent" => .valueFileEvent,
    "PeriodicTimerEvent" => .valuePeriodicTimerEvent,
    _ => throw ArgumentError('Unknown TriggerEventType value: $value'),
  };
}
