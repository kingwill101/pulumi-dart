// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_migration_specific_properties.dart';

/// Migration Entity Properties class.
class const MigrationEntityProperties({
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

  /// Display Name of the Workload.
  required final pulumi.Input<String> inventoryDisplayName,

  /// Migration path
  final pulumi.Input<String?>? migrationPath,

  /// Migration specific properties for the entity.
  final pulumi.Input<ServerMigrationSpecificProperties?>?
  migrationSpecificProperties,

  /// Migration Tool of the Migration Entity.
  final pulumi.Input<String?>? migrationTool,

  /// ARM Resource Identifier for the partner resource.
  final pulumi.Input<String?>? partnerResourceArmId,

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
      'inventoryDisplayName': inventoryDisplayName,
      'migrationPath': ?migrationPath,
      'migrationSpecificProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ServerMigrationSpecificProperties,
            Map<String, dynamic>
          >(migrationSpecificProperties, (value) => value.toMap()),
      'migrationTool': ?migrationTool,
      'partnerResourceArmId': ?partnerResourceArmId,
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
        ServerMigrationSpecificProperties.fromMap,
      ),
      migrationTool: pulumi.decodeOptionalInput(
        map['migrationTool'],
        pulumi.decodeString,
      ),
      partnerResourceArmId: pulumi.decodeOptionalInput(
        map['partnerResourceArmId'],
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
