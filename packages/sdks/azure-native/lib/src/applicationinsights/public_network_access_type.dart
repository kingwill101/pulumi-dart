import 'package:pulumi/pulumi.dart' as pulumi;

/// The network access type for accessing Application Insights query.
enum PublicNetworkAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static PublicNetworkAccessType fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccessType value: $value'),
  };
}
