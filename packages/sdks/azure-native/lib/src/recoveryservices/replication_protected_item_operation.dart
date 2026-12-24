import 'package:pulumi/pulumi.dart' as pulumi;

enum ReplicationProtectedItemOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReverseReplicate("ReverseReplicate"),
  valueCommit("Commit"),
  valuePlannedFailover("PlannedFailover"),
  valueUnplannedFailover("UnplannedFailover"),
  valueDisableProtection("DisableProtection"),
  valueTestFailover("TestFailover"),
  valueTestFailoverCleanup("TestFailoverCleanup"),
  valueFailback("Failback"),
  valueFinalizeFailback("FinalizeFailback"),
  valueCancelFailover("CancelFailover"),
  valueChangePit("ChangePit"),
  valueRepairReplication("RepairReplication"),
  valueSwitchProtection("SwitchProtection"),
  valueCompleteMigration("CompleteMigration");

  static ReplicationProtectedItemOperation fromValue(String value) =>
      switch (value) {
        "ReverseReplicate" => .valueReverseReplicate,
        "Commit" => .valueCommit,
        "PlannedFailover" => .valuePlannedFailover,
        "UnplannedFailover" => .valueUnplannedFailover,
        "DisableProtection" => .valueDisableProtection,
        "TestFailover" => .valueTestFailover,
        "TestFailoverCleanup" => .valueTestFailoverCleanup,
        "Failback" => .valueFailback,
        "FinalizeFailback" => .valueFinalizeFailback,
        "CancelFailover" => .valueCancelFailover,
        "ChangePit" => .valueChangePit,
        "RepairReplication" => .valueRepairReplication,
        "SwitchProtection" => .valueSwitchProtection,
        "CompleteMigration" => .valueCompleteMigration,
        _ => throw ArgumentError(
          'Unknown ReplicationProtectedItemOperation value: $value',
        ),
      };
}
