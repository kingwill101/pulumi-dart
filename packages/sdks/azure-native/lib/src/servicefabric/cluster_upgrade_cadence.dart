import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates when new cluster runtime version upgrades will be applied after they are released. By default is Wave0. Only applies when **clusterUpgradeMode** is set to 'Automatic'.
enum ClusterUpgradeCadence(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWave0("Wave0"),
  valueWave1("Wave1"),
  valueWave2("Wave2");

  static ClusterUpgradeCadence fromValue(String value) => switch (value) {
    "Wave0" => .valueWave0,
    "Wave1" => .valueWave1,
    "Wave2" => .valueWave2,
    _ => throw ArgumentError('Unknown ClusterUpgradeCadence value: $value'),
  };
}
