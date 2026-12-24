import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not public network access is allowed for this server. Value is optional but if passed in, must be 'Enabled' or 'Disabled'
enum PublicNetworkAccessEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PublicNetworkAccessEnum fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccessEnum value: $value'),
  };
}
