import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enable use of this backend. Permitted values are 'Enabled' or 'Disabled'
enum BackendEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static BackendEnabledState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown BackendEnabledState value: $value'),
  };
}
