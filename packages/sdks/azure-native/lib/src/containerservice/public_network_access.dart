import 'package:pulumi/pulumi.dart' as pulumi;

/// PublicNetworkAccess of the managedCluster. Allow or deny public network access for AKS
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
