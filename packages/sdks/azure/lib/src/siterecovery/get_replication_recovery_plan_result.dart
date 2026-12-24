// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_replication_recovery_plan_azure_to_azure_setting.dart';
import 'get_replication_recovery_plan_recovery_group.dart';

/// Result data returned by getReplicationRecoveryPlan.
class const GetReplicationRecoveryPlanResult({
  final List<GetReplicationRecoveryPlanAzureToAzureSetting>?
  azureToAzureSettings,
  final String? failoverDeploymentModel,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the Action.
  final String? name,

  /// `recoveryGroup` block defined as below.
  final List<GetReplicationRecoveryPlanRecoveryGroup>? recoveryGroups,
  final String? recoveryVaultId,

  /// The ID of source fabric to be recovered from.
  final String? sourceRecoveryFabricId,

  /// The ID of target fabric to recover.
  final String? targetRecoveryFabricId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureToAzureSettings': ?switch (azureToAzureSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationRecoveryPlanAzureToAzureSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'failoverDeploymentModel': ?failoverDeploymentModel,
      'id': ?id,
      'name': ?name,
      'recoveryGroups': ?switch (recoveryGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationRecoveryPlanRecoveryGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'recoveryVaultId': ?recoveryVaultId,
      'sourceRecoveryFabricId': ?sourceRecoveryFabricId,
      'targetRecoveryFabricId': ?targetRecoveryFabricId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureToAzureSettings: pulumi.decodeOptional(
        map['azureToAzureSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReplicationRecoveryPlanAzureToAzureSetting.fromMap,
        ),
      ),
      failoverDeploymentModel: pulumi.decodeOptional(
        map['failoverDeploymentModel'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recoveryGroups: pulumi.decodeOptional(
        map['recoveryGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReplicationRecoveryPlanRecoveryGroup.fromMap,
        ),
      ),
      recoveryVaultId: pulumi.decodeOptional(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      sourceRecoveryFabricId: pulumi.decodeOptional(
        map['sourceRecoveryFabricId'],
        pulumi.decodeString,
      ),
      targetRecoveryFabricId: pulumi.decodeOptional(
        map['targetRecoveryFabricId'],
        pulumi.decodeString,
      ),
    );
  }
}
