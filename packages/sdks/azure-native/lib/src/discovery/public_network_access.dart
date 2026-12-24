import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not public network access is allowed for this resource. For security reasons, it is recommended to disable it whenever possible.
enum PublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static PublicNetworkAccess fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccess value: $value'),
  };
}
