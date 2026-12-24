import 'package:pulumi/pulumi.dart' as pulumi;

/// The network access type for accessing Log Analytics query.
enum PublicNetworkAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PublicNetworkAccessType fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccessType value: $value'),
  };
}
