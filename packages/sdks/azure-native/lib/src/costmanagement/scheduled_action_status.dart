import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the scheduled action.
enum ScheduledActionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled"),
  expired("Expired");

  static ScheduledActionStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    "Expired" => .expired,
    _ => throw ArgumentError('Unknown ScheduledActionStatus value: $value'),
  };
}
