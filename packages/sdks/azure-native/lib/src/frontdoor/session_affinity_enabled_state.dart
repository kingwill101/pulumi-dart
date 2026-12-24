import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to allow session affinity on this host. Valid options are 'Enabled' or 'Disabled'
enum SessionAffinityEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static SessionAffinityEnabledState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError(
      'Unknown SessionAffinityEnabledState value: $value',
    ),
  };
}
