// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_workload_container_extended_info_response.dart';

/// Container for SQL workloads under SQL Availability Group.
class const AzureSQLAGWorkloadContainerProtectionContainerResponse({
  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'SQLAGWorkLoadContainer'.
  required final pulumi.Input<String> containerType,

  /// Additional details of a workload container.
  final pulumi.Input<AzureWorkloadContainerExtendedInfoResponse?>? extendedInfo,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Time stamp when this container was updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// Re-Do Operation
  final pulumi.Input<String?>? operationType,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,

  /// ARM ID of the virtual machine represented by this Azure Workload Container
  final pulumi.Input<String?>? sourceResourceId,

  /// Workload type for which registration was sent.
  final pulumi.Input<String?>? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'containerType': containerType,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureWorkloadContainerExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'lastUpdatedTime': ?lastUpdatedTime,
      'operationType': ?operationType,
      'protectableObjectType': ?protectableObjectType,
      'registrationStatus': ?registrationStatus,
      'sourceResourceId': ?sourceResourceId,
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      extendedInfo: pulumi.decodeOptionalObjectInput(
        map['extendedInfo'],
        AzureWorkloadContainerExtendedInfoResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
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
      registrationStatus: pulumi.decodeOptionalInput(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      workloadType: pulumi.decodeOptionalInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
