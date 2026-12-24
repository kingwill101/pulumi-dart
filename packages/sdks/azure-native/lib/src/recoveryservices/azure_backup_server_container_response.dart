// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dpmcontainer_extended_info_response.dart';

/// AzureBackupServer (DPMVenus) workload-specific protection container.
class const AzureBackupServerContainerResponse({
  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Specifies whether the container is re-registrable.
  final pulumi.Input<bool?>? canReRegister,

  /// ID of container.
  final pulumi.Input<String?>? containerId,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'AzureBackupServerContainer'.
  required final pulumi.Input<String> containerType,

  /// Backup engine Agent version
  final pulumi.Input<String?>? dpmAgentVersion,

  /// List of BackupEngines protecting the container
  final pulumi.Input<List<String>?>? dpmServers,

  /// Extended Info of the container.
  final pulumi.Input<DPMContainerExtendedInfoResponse?>? extendedInfo,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Number of protected items in the BackupEngine
  final pulumi.Input<double?>? protectedItemCount,

  /// Protection status of the container.
  final pulumi.Input<String?>? protectionStatus,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,

  /// To check if upgrade available
  final pulumi.Input<bool?>? upgradeAvailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'canReRegister': ?canReRegister,
      'containerId': ?containerId,
      'containerType': containerType,
      'dpmAgentVersion': ?dpmAgentVersion,
      'dpmServers': ?dpmServers,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DPMContainerExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'protectableObjectType': ?protectableObjectType,
      'protectedItemCount': ?protectedItemCount,
      'protectionStatus': ?protectionStatus,
      'registrationStatus': ?registrationStatus,
      'upgradeAvailable': ?upgradeAvailable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      canReRegister: pulumi.decodeOptionalInput(
        map['canReRegister'],
        pulumi.decodeBool,
      ),
      containerId: pulumi.decodeOptionalInput(
        map['containerId'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      dpmAgentVersion: pulumi.decodeOptionalInput(
        map['dpmAgentVersion'],
        pulumi.decodeString,
      ),
      dpmServers: pulumi.decodeOptionalInput(
        map['dpmServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      extendedInfo: pulumi.decodeOptionalObjectInput(
        map['extendedInfo'],
        DPMContainerExtendedInfoResponse.fromMap,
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
      protectedItemCount: pulumi.decodeOptionalInput(
        map['protectedItemCount'],
        pulumi.decodeNumber,
      ),
      protectionStatus: pulumi.decodeOptionalInput(
        map['protectionStatus'],
        pulumi.decodeString,
      ),
      registrationStatus: pulumi.decodeOptionalInput(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
      upgradeAvailable: pulumi.decodeOptionalInput(
        map['upgradeAvailable'],
        pulumi.decodeBool,
      ),
    );
  }
}
