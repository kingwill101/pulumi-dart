import 'package:pulumi/pulumi.dart' as pulumi;

/// ManagedClusterUpgradeType is the type of upgrade to be applied.
enum ManagedClusterUpgradeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  full("Full"),
  nodeImageOnly("NodeImageOnly"),
  controlPlaneOnly("ControlPlaneOnly");

  static ManagedClusterUpgradeType fromValue(String value) => switch (value) {
    "Full" => .full,
    "NodeImageOnly" => .nodeImageOnly,
    "ControlPlaneOnly" => .controlPlaneOnly,
    _ => throw ArgumentError('Unknown ManagedClusterUpgradeType value: $value'),
  };
}
