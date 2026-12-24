import 'package:pulumi/pulumi.dart' as pulumi;

/// Public Network Access Control for PrivateAccess resource.
enum PublicNetworkAccessOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PublicNetworkAccessOption fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccessOption value: $value'),
  };
}
