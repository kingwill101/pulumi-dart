// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IaaS VM workload-specific backup item representing an Azure Resource Manager virtual machine.
class const AzureIaaSComputeVMContainerResponse({
  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'Microsoft.Compute/virtualMachines'.
  required final pulumi.Input<String> containerType,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,

  /// Resource group name of Recovery Services Vault.
  final pulumi.Input<String?>? resourceGroup,

  /// Fully qualified ARM url of the virtual machine represented by this Azure IaaS VM container.
  final pulumi.Input<String?>? virtualMachineId,

  /// Specifies whether the container represents a Classic or an Azure Resource Manager VM.
  final pulumi.Input<String?>? virtualMachineVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'containerType': containerType,
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'protectableObjectType': ?protectableObjectType,
      'registrationStatus': ?registrationStatus,
      'resourceGroup': ?resourceGroup,
      'virtualMachineId': ?virtualMachineId,
      'virtualMachineVersion': ?virtualMachineVersion,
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
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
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
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      virtualMachineVersion: pulumi.decodeOptionalInput(
        map['virtualMachineVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
