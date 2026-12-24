// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_recovery_plan_azure_to_azure_settings.dart';
import 'replication_recovery_plan_boot_recovery_group.dart';
import 'replication_recovery_plan_failover_recovery_group.dart';
import 'replication_recovery_plan_shutdown_recovery_group.dart';

/// {@template pulumi_siterecovery_replication_recovery_plan_replication_recovery_plan_args_doc}
/// The set of arguments for ReplicationRecoveryPlan.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_replication_recovery_plan_replication_recovery_plan_args_doc}
class const ReplicationRecoveryPlanArgs({
  /// An `azureToAzureSettings` block as defined below.
  final pulumi.Input<ReplicationRecoveryPlanAzureToAzureSettings?>?
  azureToAzureSettings,

  /// One or more `bootRecoveryGroup` blocks as defined below.
  required final pulumi.Input<List<ReplicationRecoveryPlanBootRecoveryGroup>>
  bootRecoveryGroups,

  /// One `failoverRecoveryGroup` block as defined below.
  required final pulumi.Input<ReplicationRecoveryPlanFailoverRecoveryGroup>
  failoverRecoveryGroup,

  /// The name of the Replication Plan. The name can contain only letters, numbers, and hyphens. It should start with a letter and end with a letter or a number. Can be a maximum of 63 characters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultId,

  /// One `shutdownRecoveryGroup` block as defined below.
  required final pulumi.Input<ReplicationRecoveryPlanShutdownRecoveryGroup>
  shutdownRecoveryGroup,

  /// ID of source fabric to be recovered from. Changing this forces a new Replication Plan to be created.
  required final pulumi.Input<String> sourceRecoveryFabricId,

  /// ID of target fabric to recover. Changing this forces a new Replication Plan to be created.
  required final pulumi.Input<String> targetRecoveryFabricId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureToAzureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationRecoveryPlanAzureToAzureSettings,
            Map<String, dynamic>
          >(azureToAzureSettings, (value) => value.toMap()),
      'bootRecoveryGroups':
          pulumi.Input.mapInputValue<
            List<ReplicationRecoveryPlanBootRecoveryGroup>,
            List<Map<String, dynamic>>
          >(
            bootRecoveryGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationRecoveryPlanBootRecoveryGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failoverRecoveryGroup':
          pulumi.Input.mapInputValue<
            ReplicationRecoveryPlanFailoverRecoveryGroup,
            Map<String, dynamic>
          >(failoverRecoveryGroup, (value) => value.toMap()),
      'name': ?name,
      'recoveryVaultId': recoveryVaultId,
      'shutdownRecoveryGroup':
          pulumi.Input.mapInputValue<
            ReplicationRecoveryPlanShutdownRecoveryGroup,
            Map<String, dynamic>
          >(shutdownRecoveryGroup, (value) => value.toMap()),
      'sourceRecoveryFabricId': sourceRecoveryFabricId,
      'targetRecoveryFabricId': targetRecoveryFabricId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureToAzureSettings: pulumi.decodeOptionalObjectInput(
        map['azureToAzureSettings'],
        ReplicationRecoveryPlanAzureToAzureSettings.fromMap,
      ),
      bootRecoveryGroups: pulumi.decodeInput(
        map['bootRecoveryGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationRecoveryPlanBootRecoveryGroup.fromMap,
        ),
      ),
      failoverRecoveryGroup: pulumi.decodeObjectInput(
        map['failoverRecoveryGroup'],
        ReplicationRecoveryPlanFailoverRecoveryGroup.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      shutdownRecoveryGroup: pulumi.decodeObjectInput(
        map['shutdownRecoveryGroup'],
        ReplicationRecoveryPlanShutdownRecoveryGroup.fromMap,
      ),
      sourceRecoveryFabricId: pulumi.decodeInput(
        map['sourceRecoveryFabricId'],
        pulumi.decodeString,
      ),
      targetRecoveryFabricId: pulumi.decodeInput(
        map['targetRecoveryFabricId'],
        pulumi.decodeString,
      ),
    );
  }
}
