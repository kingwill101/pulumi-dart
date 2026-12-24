// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Storage Account workload-specific container.
class const AzureStorageContainerResponse({
  /// Whether storage account lock is to be acquired for this container or not.
  final pulumi.Input<String?>? acquireStorageAccountLock,

  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'StorageContainer'.
  required final pulumi.Input<String> containerType,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Re-Do Operation
  final pulumi.Input<String?>? operationType,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Number of items backed up in this container.
  final pulumi.Input<double?>? protectedItemCount,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,

  /// Resource group name of Recovery Services Vault.
  final pulumi.Input<String?>? resourceGroup,

  /// Fully qualified ARM url.
  final pulumi.Input<String?>? sourceResourceId,

  /// Storage account version.
  final pulumi.Input<String?>? storageAccountVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acquireStorageAccountLock': ?acquireStorageAccountLock,
      'backupManagementType': ?backupManagementType,
      'containerType': containerType,
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'operationType': ?operationType,
      'protectableObjectType': ?protectableObjectType,
      'protectedItemCount': ?protectedItemCount,
      'registrationStatus': ?registrationStatus,
      'resourceGroup': ?resourceGroup,
      'sourceResourceId': ?sourceResourceId,
      'storageAccountVersion': ?storageAccountVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acquireStorageAccountLock: pulumi.decodeOptionalInput(
        map['acquireStorageAccountLock'],
        pulumi.decodeString,
      ),
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      protectableObjectType: pulumi.decodeOptionalInput(
        map['protectableObjectType'],
        pulumi.decodeString,
      ),
      protectedItemCount: pulumi.decodeOptionalInput(
        map['protectedItemCount'],
        pulumi.decodeNumber,
      ),
      registrationStatus: pulumi.decodeOptionalInput(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      storageAccountVersion: pulumi.decodeOptionalInput(
        map['storageAccountVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
