// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_get_replication_recovery_plan_get_replication_recovery_plan_args_doc}
/// Arguments for getReplicationRecoveryPlan.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_get_replication_recovery_plan_get_replication_recovery_plan_args_doc}
class const GetReplicationRecoveryPlanArgs({
  /// The name of the Replication Plan.
  required final pulumi.Input<String> name,

  /// The ID of the vault that should be updated.
  required final pulumi.Input<String> recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'recoveryVaultId': recoveryVaultId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
