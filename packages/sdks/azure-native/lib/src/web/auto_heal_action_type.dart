import 'package:pulumi/pulumi.dart' as pulumi;

/// Predefined action to be taken.
enum AutoHealActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRecycle("Recycle"),
  valueLogEvent("LogEvent"),
  valueCustomAction("CustomAction");

  static AutoHealActionType fromValue(String value) => switch (value) {
    "Recycle" => .valueRecycle,
    "LogEvent" => .valueLogEvent,
    "CustomAction" => .valueCustomAction,
    _ => throw ArgumentError('Unknown AutoHealActionType value: $value'),
  };
}
