// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_vm_disk_details_response.dart';
import 'health_error_response.dart';
import 'in_mage_azure_v2_managed_disk_details_response.dart';
import 'in_mage_azure_v2_protected_disk_details_response.dart';
import 'in_mage_azure_v2_switch_provider_blocking_error_details_response.dart';
import 'in_mage_azure_v2_switch_provider_details_response.dart';
import 'osupgrade_supported_versions_response.dart';
import 'vmnic_details_response.dart';

/// InMageAzureV2 provider specific settings.
class const InMageAzureV2ReplicationDetailsResponse({
  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// The agent version.
  final pulumi.Input<String?>? agentVersion,

  /// A value indicating all available inplace OS Upgrade configurations.
  final pulumi.Input<List<OSUpgradeSupportedVersionsResponse>?>?
  allAvailableOSUpgradeConfigurations,

  /// Azure VM Disk details.
  final pulumi.Input<List<AzureVmDiskDetailsResponse>?>? azureVMDiskDetails,

  /// The target generation for this protected item.
  final pulumi.Input<String?>? azureVmGeneration,

  /// The compressed data change rate in MB.
  final pulumi.Input<double?>? compressedDataRateInMB,

  /// The datastores of the on-premise machine. Value can be list of strings that contain datastore names.
  final pulumi.Input<List<String>?>? datastores,

  /// A value indicating the discovery type of the machine. Value can be vCenter or physical.
  final pulumi.Input<String?>? discoveryType,

  /// A value indicating whether any disk is resized for this VM.
  final pulumi.Input<String?>? diskResized,

  /// The selected option to enable RDP\SSH on target vm after failover. String value of SrsDataContract.EnableRDPOnTargetOption enum.
  final pulumi.Input<String?>? enableRdpOnTargetOption,

  /// The firmware type of this protected item.
  final pulumi.Input<String?>? firmwareType,

  /// The infrastructure VM Id.
  final pulumi.Input<String?>? infrastructureVmId,

  /// Gets the Instance type.
  /// Expected value is 'InMageAzureV2'.
  required final pulumi.Input<String> instanceType,

  /// The source IP address.
  final pulumi.Input<String?>? ipAddress,

  /// A value indicating whether additional IR stats are available or not.
  final pulumi.Input<bool?>? isAdditionalStatsAvailable,

  /// A value indicating whether installed agent needs to be updated.
  final pulumi.Input<String?>? isAgentUpdateRequired,

  /// A value indicating whether the source server requires a restart after update.
  final pulumi.Input<String?>? isRebootAfterUpdateRequired,

  /// The last heartbeat received from the source server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The last recovery point received time.
  required final pulumi.Input<String> lastRecoveryPointReceived,

  /// The last RPO calculated time.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// The last update time received from on-prem components.
  final pulumi.Input<String?>? lastUpdateReceivedTime,

  /// License Type of the VM to be used.
  final pulumi.Input<String?>? licenseType,

  /// The master target Id.
  final pulumi.Input<String?>? masterTargetId,

  /// The multi vm group Id.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi vm group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// A value indicating whether multi vm sync is enabled or disabled.
  final pulumi.Input<String?>? multiVmSyncStatus,

  /// The id of the disk containing the OS.
  final pulumi.Input<String?>? osDiskId,

  /// The name of the OS on the VM.
  required final pulumi.Input<String> osName,

  /// The type of the OS on the VM.
  final pulumi.Input<String?>? osType,

  /// The OS Version of the protected item.
  final pulumi.Input<String?>? osVersion,

  /// The process server Id.
  final pulumi.Input<String?>? processServerId,

  /// The process server name.
  final pulumi.Input<String?>? processServerName,

  /// The list of protected disks.
  final pulumi.Input<List<InMageAzureV2ProtectedDiskDetailsResponse>?>?
  protectedDisks,

  /// The list of protected managed disks.
  final pulumi.Input<List<InMageAzureV2ManagedDiskDetailsResponse>?>?
  protectedManagedDisks,

  /// The protection stage.
  final pulumi.Input<String?>? protectionStage,

  /// The recovery availability set Id.
  final pulumi.Input<String?>? recoveryAvailabilitySetId,

  /// The ARM id of the log storage account used for replication. This will be set to null if no log storage account was provided during enable protection.
  final pulumi.Input<String?>? recoveryAzureLogStorageAccountId,

  /// The target resource group Id.
  final pulumi.Input<String?>? recoveryAzureResourceGroupId,

  /// The recovery Azure storage account.
  final pulumi.Input<String?>? recoveryAzureStorageAccount,

  /// Recovery Azure given name.
  final pulumi.Input<String?>? recoveryAzureVMName,

  /// The Recovery Azure VM size.
  final pulumi.Input<String?>? recoveryAzureVMSize,

  /// The replica id of the protected item.
  final pulumi.Input<String?>? replicaId,

  /// The resync progress percentage.
  final pulumi.Input<int?>? resyncProgressPercentage,

  /// The RPO in seconds.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The tags for the seed managed disks.
  final pulumi.Input<Map<String, String>?>? seedManagedDiskTags,

  /// The selected recovery azure network Id.
  final pulumi.Input<String?>? selectedRecoveryAzureNetworkId,

  /// The selected source nic Id which will be used as the primary nic during failover.
  final pulumi.Input<String?>? selectedSourceNicId,

  /// The test failover virtual network.
  final pulumi.Input<String?>? selectedTfoAzureNetworkId,

  /// The CPU count of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmCpuCount,

  /// The RAM size of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmRamSizeInMB,

  /// The SQL Server license type.
  final pulumi.Input<String?>? sqlServerLicenseType,

  /// A value indicating the inplace OS Upgrade version.
  final pulumi.Input<List<String>?>? supportedOSVersions,

  /// The switch provider blocking error information.
  final pulumi.Input<
    List<InMageAzureV2SwitchProviderBlockingErrorDetailsResponse>?
  >?
  switchProviderBlockingErrorDetails,

  /// The switch provider blocking error information.
  final pulumi.Input<InMageAzureV2SwitchProviderDetailsResponse?>?
  switchProviderDetails,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The tags for the target managed disks.
  final pulumi.Input<Map<String, String>?>? targetManagedDiskTags,

  /// The tags for the target NICs.
  final pulumi.Input<Map<String, String>?>? targetNicTags,

  /// The target proximity placement group Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The ARM Id of the target Azure VM. This value will be null until the VM is failed over. Only after failure it will be populated with the ARM Id of the Azure VM.
  final pulumi.Input<String?>? targetVmId,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,

  /// The total transferred data in bytes.
  final pulumi.Input<double?>? totalDataTransferred,

  /// The progress health.
  final pulumi.Input<String?>? totalProgressHealth,

  /// The uncompressed data change rate in MB.
  final pulumi.Input<double?>? uncompressedDataRateInMB,

  /// A value indicating whether managed disks should be used during failover.
  final pulumi.Input<String?>? useManagedDisks,

  /// The vCenter infrastructure Id.
  final pulumi.Input<String?>? vCenterInfrastructureId,

  /// The validation errors of the on-premise machine Value can be list of validation errors.
  final pulumi.Input<List<HealthErrorResponse>?>? validationErrors,

  /// The OS disk VHD name.
  final pulumi.Input<String?>? vhdName,

  /// The virtual machine Id.
  final pulumi.Input<String?>? vmId,

  /// The PE Network details.
  final pulumi.Input<List<VMNicDetailsResponse>?>? vmNics,

  /// The protection state for the vm.
  final pulumi.Input<String?>? vmProtectionState,

  /// The protection state description for the vm.
  final pulumi.Input<String?>? vmProtectionStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentExpiryDate': ?agentExpiryDate,
      'agentVersion': ?agentVersion,
      'allAvailableOSUpgradeConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OSUpgradeSupportedVersionsResponse>,
            List<Map<String, dynamic>>
          >(
            allAvailableOSUpgradeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OSUpgradeSupportedVersionsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureVMDiskDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureVmDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            azureVMDiskDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AzureVmDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureVmGeneration': ?azureVmGeneration,
      'compressedDataRateInMB': ?compressedDataRateInMB,
      'datastores': ?datastores,
      'discoveryType': ?discoveryType,
      'diskResized': ?diskResized,
      'enableRdpOnTargetOption': ?enableRdpOnTargetOption,
      'firmwareType': ?firmwareType,
      'infrastructureVmId': ?infrastructureVmId,
      'instanceType': instanceType,
      'ipAddress': ?ipAddress,
      'isAdditionalStatsAvailable': ?isAdditionalStatsAvailable,
      'isAgentUpdateRequired': ?isAgentUpdateRequired,
      'isRebootAfterUpdateRequired': ?isRebootAfterUpdateRequired,
      'lastHeartbeat': ?lastHeartbeat,
      'lastRecoveryPointReceived': lastRecoveryPointReceived,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'lastUpdateReceivedTime': ?lastUpdateReceivedTime,
      'licenseType': ?licenseType,
      'masterTargetId': ?masterTargetId,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'multiVmSyncStatus': ?multiVmSyncStatus,
      'osDiskId': ?osDiskId,
      'osName': osName,
      'osType': ?osType,
      'osVersion': ?osVersion,
      'processServerId': ?processServerId,
      'processServerName': ?processServerName,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageAzureV2ProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageAzureV2ProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageAzureV2ManagedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageAzureV2ManagedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectionStage': ?protectionStage,
      'recoveryAvailabilitySetId': ?recoveryAvailabilitySetId,
      'recoveryAzureLogStorageAccountId': ?recoveryAzureLogStorageAccountId,
      'recoveryAzureResourceGroupId': ?recoveryAzureResourceGroupId,
      'recoveryAzureStorageAccount': ?recoveryAzureStorageAccount,
      'recoveryAzureVMName': ?recoveryAzureVMName,
      'recoveryAzureVMSize': ?recoveryAzureVMSize,
      'replicaId': ?replicaId,
      'resyncProgressPercentage': ?resyncProgressPercentage,
      'rpoInSeconds': ?rpoInSeconds,
      'seedManagedDiskTags': ?seedManagedDiskTags,
      'selectedRecoveryAzureNetworkId': ?selectedRecoveryAzureNetworkId,
      'selectedSourceNicId': ?selectedSourceNicId,
      'selectedTfoAzureNetworkId': ?selectedTfoAzureNetworkId,
      'sourceVmCpuCount': ?sourceVmCpuCount,
      'sourceVmRamSizeInMB': ?sourceVmRamSizeInMB,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'supportedOSVersions': ?supportedOSVersions,
      'switchProviderBlockingErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageAzureV2SwitchProviderBlockingErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            switchProviderBlockingErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  InMageAzureV2SwitchProviderBlockingErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'switchProviderDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageAzureV2SwitchProviderDetailsResponse,
            Map<String, dynamic>
          >(switchProviderDetails, (value) => value.toMap()),
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetManagedDiskTags': ?targetManagedDiskTags,
      'targetNicTags': ?targetNicTags,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetVmId': ?targetVmId,
      'targetVmTags': ?targetVmTags,
      'totalDataTransferred': ?totalDataTransferred,
      'totalProgressHealth': ?totalProgressHealth,
      'uncompressedDataRateInMB': ?uncompressedDataRateInMB,
      'useManagedDisks': ?useManagedDisks,
      'vCenterInfrastructureId': ?vCenterInfrastructureId,
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vhdName': ?vhdName,
      'vmId': ?vmId,
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  VMNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmProtectionState': ?vmProtectionState,
      'vmProtectionStateDescription': ?vmProtectionStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentExpiryDate: pulumi.decodeOptionalInput(
        map['agentExpiryDate'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      allAvailableOSUpgradeConfigurations: pulumi.decodeOptionalInput(
        map['allAvailableOSUpgradeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OSUpgradeSupportedVersionsResponse.fromMap,
        ),
      ),
      azureVMDiskDetails: pulumi.decodeOptionalInput(
        map['azureVMDiskDetails'],
        (value) =>
            pulumi.decodeObjectList(value, AzureVmDiskDetailsResponse.fromMap),
      ),
      azureVmGeneration: pulumi.decodeOptionalInput(
        map['azureVmGeneration'],
        pulumi.decodeString,
      ),
      compressedDataRateInMB: pulumi.decodeOptionalInput(
        map['compressedDataRateInMB'],
        pulumi.decodeNumber,
      ),
      datastores: pulumi.decodeOptionalInput(
        map['datastores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      discoveryType: pulumi.decodeOptionalInput(
        map['discoveryType'],
        pulumi.decodeString,
      ),
      diskResized: pulumi.decodeOptionalInput(
        map['diskResized'],
        pulumi.decodeString,
      ),
      enableRdpOnTargetOption: pulumi.decodeOptionalInput(
        map['enableRdpOnTargetOption'],
        pulumi.decodeString,
      ),
      firmwareType: pulumi.decodeOptionalInput(
        map['firmwareType'],
        pulumi.decodeString,
      ),
      infrastructureVmId: pulumi.decodeOptionalInput(
        map['infrastructureVmId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      isAdditionalStatsAvailable: pulumi.decodeOptionalInput(
        map['isAdditionalStatsAvailable'],
        pulumi.decodeBool,
      ),
      isAgentUpdateRequired: pulumi.decodeOptionalInput(
        map['isAgentUpdateRequired'],
        pulumi.decodeString,
      ),
      isRebootAfterUpdateRequired: pulumi.decodeOptionalInput(
        map['isRebootAfterUpdateRequired'],
        pulumi.decodeString,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      lastRecoveryPointReceived: pulumi.decodeInput(
        map['lastRecoveryPointReceived'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      lastUpdateReceivedTime: pulumi.decodeOptionalInput(
        map['lastUpdateReceivedTime'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      masterTargetId: pulumi.decodeOptionalInput(
        map['masterTargetId'],
        pulumi.decodeString,
      ),
      multiVmGroupId: pulumi.decodeOptionalInput(
        map['multiVmGroupId'],
        pulumi.decodeString,
      ),
      multiVmGroupName: pulumi.decodeOptionalInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      multiVmSyncStatus: pulumi.decodeOptionalInput(
        map['multiVmSyncStatus'],
        pulumi.decodeString,
      ),
      osDiskId: pulumi.decodeOptionalInput(
        map['osDiskId'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      processServerId: pulumi.decodeOptionalInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      processServerName: pulumi.decodeOptionalInput(
        map['processServerName'],
        pulumi.decodeString,
      ),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageAzureV2ProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      protectedManagedDisks: pulumi.decodeOptionalInput(
        map['protectedManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageAzureV2ManagedDiskDetailsResponse.fromMap,
        ),
      ),
      protectionStage: pulumi.decodeOptionalInput(
        map['protectionStage'],
        pulumi.decodeString,
      ),
      recoveryAvailabilitySetId: pulumi.decodeOptionalInput(
        map['recoveryAvailabilitySetId'],
        pulumi.decodeString,
      ),
      recoveryAzureLogStorageAccountId: pulumi.decodeOptionalInput(
        map['recoveryAzureLogStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryAzureResourceGroupId: pulumi.decodeOptionalInput(
        map['recoveryAzureResourceGroupId'],
        pulumi.decodeString,
      ),
      recoveryAzureStorageAccount: pulumi.decodeOptionalInput(
        map['recoveryAzureStorageAccount'],
        pulumi.decodeString,
      ),
      recoveryAzureVMName: pulumi.decodeOptionalInput(
        map['recoveryAzureVMName'],
        pulumi.decodeString,
      ),
      recoveryAzureVMSize: pulumi.decodeOptionalInput(
        map['recoveryAzureVMSize'],
        pulumi.decodeString,
      ),
      replicaId: pulumi.decodeOptionalInput(
        map['replicaId'],
        pulumi.decodeString,
      ),
      resyncProgressPercentage: pulumi.decodeOptionalInput(
        map['resyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
      seedManagedDiskTags: pulumi.decodeOptionalInput(
        map['seedManagedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selectedRecoveryAzureNetworkId: pulumi.decodeOptionalInput(
        map['selectedRecoveryAzureNetworkId'],
        pulumi.decodeString,
      ),
      selectedSourceNicId: pulumi.decodeOptionalInput(
        map['selectedSourceNicId'],
        pulumi.decodeString,
      ),
      selectedTfoAzureNetworkId: pulumi.decodeOptionalInput(
        map['selectedTfoAzureNetworkId'],
        pulumi.decodeString,
      ),
      sourceVmCpuCount: pulumi.decodeOptionalInput(
        map['sourceVmCpuCount'],
        pulumi.decodeInt,
      ),
      sourceVmRamSizeInMB: pulumi.decodeOptionalInput(
        map['sourceVmRamSizeInMB'],
        pulumi.decodeInt,
      ),
      sqlServerLicenseType: pulumi.decodeOptionalInput(
        map['sqlServerLicenseType'],
        pulumi.decodeString,
      ),
      supportedOSVersions: pulumi.decodeOptionalInput(
        map['supportedOSVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      switchProviderBlockingErrorDetails: pulumi.decodeOptionalInput(
        map['switchProviderBlockingErrorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageAzureV2SwitchProviderBlockingErrorDetailsResponse.fromMap,
        ),
      ),
      switchProviderDetails: pulumi.decodeOptionalObjectInput(
        map['switchProviderDetails'],
        InMageAzureV2SwitchProviderDetailsResponse.fromMap,
      ),
      targetAvailabilityZone: pulumi.decodeOptionalInput(
        map['targetAvailabilityZone'],
        pulumi.decodeString,
      ),
      targetManagedDiskTags: pulumi.decodeOptionalInput(
        map['targetManagedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['targetProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      targetVmId: pulumi.decodeOptionalInput(
        map['targetVmId'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalDataTransferred: pulumi.decodeOptionalInput(
        map['totalDataTransferred'],
        pulumi.decodeNumber,
      ),
      totalProgressHealth: pulumi.decodeOptionalInput(
        map['totalProgressHealth'],
        pulumi.decodeString,
      ),
      uncompressedDataRateInMB: pulumi.decodeOptionalInput(
        map['uncompressedDataRateInMB'],
        pulumi.decodeNumber,
      ),
      useManagedDisks: pulumi.decodeOptionalInput(
        map['useManagedDisks'],
        pulumi.decodeString,
      ),
      vCenterInfrastructureId: pulumi.decodeOptionalInput(
        map['vCenterInfrastructureId'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeOptionalInput(
        map['validationErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      vhdName: pulumi.decodeOptionalInput(map['vhdName'], pulumi.decodeString),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) => pulumi.decodeObjectList(value, VMNicDetailsResponse.fromMap),
      ),
      vmProtectionState: pulumi.decodeOptionalInput(
        map['vmProtectionState'],
        pulumi.decodeString,
      ),
      vmProtectionStateDescription: pulumi.decodeOptionalInput(
        map['vmProtectionStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
