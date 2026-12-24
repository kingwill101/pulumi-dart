import 'package:pulumi/pulumi.dart' as pulumi;

/// Connectivity to internet is enabled or disabled
enum InternetEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static InternetEnum fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown InternetEnum value: $value'),
  };
}
