import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope specifies the upgrade scope which upgrades are blocked by the exclusion.
enum MaintenanceExclusionOptionsScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noUpgrades("NO_UPGRADES"),
  noMinorUpgrades("NO_MINOR_UPGRADES"),
  noMinorOrNodeUpgrades("NO_MINOR_OR_NODE_UPGRADES");

  static MaintenanceExclusionOptionsScope fromValue(String value) =>
      switch (value) {
        "NO_UPGRADES" => .noUpgrades,
        "NO_MINOR_UPGRADES" => .noMinorUpgrades,
        "NO_MINOR_OR_NODE_UPGRADES" => .noMinorOrNodeUpgrades,
        _ => throw ArgumentError(
          'Unknown MaintenanceExclusionOptionsScope value: $value',
        ),
      };
}
