import 'package:pulumi/pulumi.dart' as pulumi;

/// The current status of trigger.
enum TriggerStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static TriggerStatus fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown TriggerStatus value: $value'),
  };
}
