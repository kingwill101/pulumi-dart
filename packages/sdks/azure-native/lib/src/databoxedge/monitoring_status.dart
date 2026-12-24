import 'package:pulumi/pulumi.dart' as pulumi;

/// Current monitoring status of the share.
enum MonitoringStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static MonitoringStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown MonitoringStatus value: $value'),
  };
}
