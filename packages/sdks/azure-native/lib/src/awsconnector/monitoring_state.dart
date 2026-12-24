import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum MonitoringState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  disabling("disabling"),
  enabled("enabled"),
  pending("pending");

  static MonitoringState fromValue(String value) => switch (value) {
    "disabled" => .disabled,
    "disabling" => .disabling,
    "enabled" => .enabled,
    "pending" => .pending,
    _ => throw ArgumentError('Unknown MonitoringState value: $value'),
  };
}
