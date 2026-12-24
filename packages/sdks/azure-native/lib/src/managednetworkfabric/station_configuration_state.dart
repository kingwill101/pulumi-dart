import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabling a station. Either True/False.
enum StationConfigurationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static StationConfigurationState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown StationConfigurationState value: $value'),
  };
}
