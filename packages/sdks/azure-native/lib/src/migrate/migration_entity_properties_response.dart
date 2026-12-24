// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_migration_specific_properties_response.dart';

/// Migration Entity Properties class.
class const MigrationEntityPropertiesResponse({
  /// Assessed Entity ARM Id
  final pulumi.Input<String?>? assessedEntityArmId,

  /// Associated Assessment Id
  final pulumi.Input<String?>? associatedAssessmentId,

  /// inventory resource id
  required final pulumi.Input<String> associatedInventoryResourceId,

  /// associated Migration Entity Group Id
  final pulumi.Input<List<String>?>? associatedMigrationEntityGroupIds,

  /// associated Wave Id
  final pulumi.Input<String?>? associatedWaveId,

  /// Execution Readiness of Migration Entity.
  required final pulumi.Input<String> executionReadiness,

  /// Execution Stage of Migration Entity.
  required final pulumi.Input<String> executionStage,

  /// Execution start date for Migration Entity.
  required final pulumi.Input<String> executionStartDate,

  /// Execution Status of Migration Entity.
  required final pulumi.Input<String> executionStatus,

  /// Display Name of the Workload.
  required final pulumi.Input<String> inventoryDisplayName,

  /// Migration path
  final pulumi.Input<String?>? migrationPath,

  /// Migration specific properties for the entity.
  final pulumi.Input<ServerMigrationSpecificPropertiesResponse?>?
  migrationSpecificProperties,

  /// Strategy of Migration Entity.
  required final pulumi.Input<String> migrationStrategy,

  /// Migration Tool of the Migration Entity.
  final pulumi.Input<String?>? migrationTool,

  /// ARM Resource Identifier for the partner resource.
  final pulumi.Input<String?>? partnerResourceArmId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Target of the Migration Entity.
  final pulumi.Input<String?>? target,

  /// target Azure Resource ARM Id.
  final pulumi.Input<String?>? targetAzureResourceArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessedEntityArmId': ?assessedEntityArmId,
      'associatedAssessmentId': ?associatedAssessmentId,
      'associatedInventoryResourceId': associatedInventoryResourceId,
      'associatedMigrationEntityGroupIds': ?associatedMigrationEntityGroupIds,
      'associatedWaveId': ?associatedWaveId,
      'executionReadiness': executionReadiness,
      'executionStage': executionStage,
      'executionStartDate': executionStartDate,
      'executionStatus': executionStatus,
      'inventoryDisplayName': inventoryDisplayName,
      'migrationPath': ?migrationPath,
      'migrationSpecificProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ServerMigrationSpecificPropertiesResponse,
            Map<String, dynamic>
          >(migrationSpecificProperties, (value) => value.toMap()),
      'migrationStrategy': migrationStrategy,
      'migrationTool': ?migrationTool,
      'partnerResourceArmId': ?partnerResourceArmId,
      'provisioningState': provisioningState,
      'target': ?target,
      'targetAzureResourceArmId': ?targetAzureResourceArmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessedEntityArmId: pulumi.decodeOptionalInput(
        map['assessedEntityArmId'],
        pulumi.decodeString,
      ),
      associatedAssessmentId: pulumi.decodeOptionalInput(
        map['associatedAssessmentId'],
        pulumi.decodeString,
      ),
      associatedInventoryResourceId: pulumi.decodeInput(
        map['associatedInventoryResourceId'],
        pulumi.decodeString,
      ),
      associatedMigrationEntityGroupIds: pulumi.decodeOptionalInput(
        map['associatedMigrationEntityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      associatedWaveId: pulumi.decodeOptionalInput(
        map['associatedWaveId'],
        pulumi.decodeString,
      ),
      executionReadiness: pulumi.decodeInput(
        map['executionReadiness'],
        pulumi.decodeString,
      ),
      executionStage: pulumi.decodeInput(
        map['executionStage'],
        pulumi.decodeString,
      ),
      executionStartDate: pulumi.decodeInput(
        map['executionStartDate'],
        pulumi.decodeString,
      ),
      executionStatus: pulumi.decodeInput(
        map['executionStatus'],
        pulumi.decodeString,
      ),
      inventoryDisplayName: pulumi.decodeInput(
        map['inventoryDisplayName'],
        pulumi.decodeString,
      ),
      migrationPath: pulumi.decodeOptionalInput(
        map['migrationPath'],
        pulumi.decodeString,
      ),
      migrationSpecificProperties: pulumi.decodeOptionalObjectInput(
        map['migrationSpecificProperties'],
        ServerMigrationSpecificPropertiesResponse.fromMap,
      ),
      migrationStrategy: pulumi.decodeInput(
        map['migrationStrategy'],
        pulumi.decodeString,
      ),
      migrationTool: pulumi.decodeOptionalInput(
        map['migrationTool'],
        pulumi.decodeString,
      ),
      partnerResourceArmId: pulumi.decodeOptionalInput(
        map['partnerResourceArmId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      targetAzureResourceArmId: pulumi.decodeOptionalInput(
        map['targetAzureResourceArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
