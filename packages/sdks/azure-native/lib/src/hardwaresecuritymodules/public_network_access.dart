import 'package:pulumi/pulumi.dart' as pulumi;

/// The Cloud HSM Cluster public network access
enum PublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled");

  static PublicNetworkAccess fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PublicNetworkAccess value: $value'),
  };
}
