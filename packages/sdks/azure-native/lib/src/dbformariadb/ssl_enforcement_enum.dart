import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable ssl enforcement or not when connect to server.
enum SslEnforcementEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SslEnforcementEnum fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SslEnforcementEnum value: $value'),
  };
}
