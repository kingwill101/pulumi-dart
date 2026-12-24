import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or disable ssl for scoring
enum SslConfigStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled"),
  auto("Auto");

  static SslConfigStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    "Auto" => .auto,
    _ => throw ArgumentError('Unknown SslConfigStatus value: $value'),
  };
}
