import 'package:pulumi/pulumi.dart' as pulumi;

/// Action. Rolloback or Upgrade.
enum UpgradeHistoryEntryAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  upgrade("UPGRADE"),
  rollback("ROLLBACK");

  static UpgradeHistoryEntryAction fromValue(String value) => switch (value) {
    "ACTION_UNSPECIFIED" => .actionUnspecified,
    "UPGRADE" => .upgrade,
    "ROLLBACK" => .rollback,
    _ => throw ArgumentError('Unknown UpgradeHistoryEntryAction value: $value'),
  };
}
