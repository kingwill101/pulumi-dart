import 'package:pulumi/pulumi.dart' as pulumi;

/// The compensating action to perform when a Monitored upgrade encounters monitoring policy or health policy violations. Invalid indicates the failure action is invalid. Rollback specifies that the upgrade will start rolling back automatically. Manual indicates that the upgrade will switch to UnmonitoredManual upgrade mode.
enum FailureAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRollback("Rollback"),
  valueManual("Manual");

  static FailureAction fromValue(String value) => switch (value) {
    "Rollback" => .valueRollback,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown FailureAction value: $value'),
  };
}
