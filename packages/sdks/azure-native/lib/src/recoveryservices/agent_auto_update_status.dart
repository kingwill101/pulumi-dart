import 'package:pulumi/pulumi.dart' as pulumi;

/// A value indicating whether the auto update is enabled.
enum AgentAutoUpdateStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static AgentAutoUpdateStatus fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown AgentAutoUpdateStatus value: $value'),
  };
}
