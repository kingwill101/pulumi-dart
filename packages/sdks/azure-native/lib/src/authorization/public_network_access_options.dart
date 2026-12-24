import 'package:pulumi/pulumi.dart' as pulumi;

enum PublicNetworkAccessOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PublicNetworkAccessOptions fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown PublicNetworkAccessOptions value: $value',
    ),
  };
}
