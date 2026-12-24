import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets allow or disallow public network access to Azure Monitor Workspace
enum PublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PublicNetworkAccess fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccess value: $value'),
  };
}
