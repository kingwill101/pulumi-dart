import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode used to monitor health during a rolling upgrade. The values are Monitored, and UnmonitoredAuto.
enum RollingUpgradeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonitored("Monitored"),
  valueUnmonitoredAuto("UnmonitoredAuto");

  static RollingUpgradeMode fromValue(String value) => switch (value) {
    "Monitored" => .valueMonitored,
    "UnmonitoredAuto" => .valueUnmonitoredAuto,
    _ => throw ArgumentError('Unknown RollingUpgradeMode value: $value'),
  };
}
