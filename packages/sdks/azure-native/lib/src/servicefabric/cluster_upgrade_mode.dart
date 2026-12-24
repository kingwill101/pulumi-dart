import 'package:pulumi/pulumi.dart' as pulumi;

/// The upgrade mode of the cluster when new Service Fabric runtime version is available.
enum ClusterUpgradeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("Automatic"),
  valueManual("Manual");

  static ClusterUpgradeMode fromValue(String value) => switch (value) {
    "Automatic" => .valueAutomatic,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown ClusterUpgradeMode value: $value'),
  };
}
