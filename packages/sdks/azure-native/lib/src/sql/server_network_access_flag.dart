import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not to restrict outbound network access for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
enum ServerNetworkAccessFlag(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ServerNetworkAccessFlag fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ServerNetworkAccessFlag value: $value'),
  };
}
