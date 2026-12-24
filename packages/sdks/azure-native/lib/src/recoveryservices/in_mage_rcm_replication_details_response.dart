// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_rcm_agent_upgrade_blocking_error_details_response.dart';
import 'in_mage_rcm_discovered_protected_vm_details_response.dart';
import 'in_mage_rcm_last_agent_upgrade_error_details_response.dart';
import 'in_mage_rcm_mobility_agent_details_response.dart';
import 'in_mage_rcm_nic_details_response.dart';
import 'in_mage_rcm_protected_disk_details_response.dart';
import 'in_mage_rcm_un_protected_disk_details_response.dart';
import 'security_profile_properties_response.dart';
import 'user_created_resource_tag_response.dart';

/// InMageRcm provider specific details.
class const InMageRcmReplicationDetailsResponse({
  /// The agent version to which last agent upgrade was attempted.
  required final pulumi.Input<String> agentUpgradeAttemptToVersion,

  /// The agent upgrade blocking error information.
  final pulumi.Input<List<InMageRcmAgentUpgradeBlockingErrorDetailsResponse>?>?
  agentUpgradeBlockingErrorDetails,

  /// The agent upgrade job Id.
  required final pulumi.Input<String> agentUpgradeJobId,

  /// The agent auto upgrade state.
  required final pulumi.Input<String> agentUpgradeState,

  /// The allocated memory in MB.
  required final pulumi.Input<double> allocatedMemoryInMB,

  /// The discovered VM details.
  final pulumi.Input<InMageRcmDiscoveredProtectedVmDetailsResponse?>?
  discoveredVmDetails,

  /// The type of the discovered VM.
  required final pulumi.Input<String> discoveryType,

  /// The ARM Id of the discovered VM.
  required final pulumi.Input<String> fabricDiscoveryMachineId,

  /// The recovery point Id to which the VM was failed over.
  required final pulumi.Input<String> failoverRecoveryPointId,

  /// The firmware type.
  required final pulumi.Input<String> firmwareType,

  /// The initial replication processed bytes. This includes sum of total bytes transferred and matched bytes on all selected disks in source VM.
  required final pulumi.Input<double> initialReplicationProcessedBytes,

  /// The initial replication progress health.
  required final pulumi.Input<String> initialReplicationProgressHealth,

  /// The initial replication progress percentage. This is calculated based on total bytes processed for all disks in the source VM.
  required final pulumi.Input<int> initialReplicationProgressPercentage,

  /// The initial replication transferred bytes from source VM to azure for all selected disks on source VM.
  required final pulumi.Input<double> initialReplicationTransferredBytes,

  /// Gets the Instance type.
  /// Expected value is 'InMageRcm'.
  required final pulumi.Input<String> instanceType,

  /// The virtual machine internal identifier.
  required final pulumi.Input<String> internalIdentifier,

  /// A value indicating whether agent registration was successful after failover.
  required final pulumi.Input<bool> isAgentRegistrationSuccessfulAfterFailover,

  /// A value indicating whether last agent upgrade was successful or not.
  required final pulumi.Input<String> isLastUpgradeSuccessful,

  /// The last agent upgrade error information.
  final pulumi.Input<List<InMageRcmLastAgentUpgradeErrorDetailsResponse>?>?
  lastAgentUpgradeErrorDetails,

  /// The last agent upgrade type.
  required final pulumi.Input<String> lastAgentUpgradeType,

  /// The last recovery point Id.
  required final pulumi.Input<String> lastRecoveryPointId,

  /// The last recovery point received time.
  required final pulumi.Input<String> lastRecoveryPointReceived,

  /// The last recovery point objective calculated time.
  required final pulumi.Input<String> lastRpoCalculatedTime,

  /// The last recovery point objective value.
  required final pulumi.Input<double> lastRpoInSeconds,

  /// License Type of the VM to be used.
  final pulumi.Input<String?>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<String?>? linuxLicenseType,

  /// The mobility agent information.
  final pulumi.Input<InMageRcmMobilityAgentDetailsResponse?>?
  mobilityAgentDetails,

  /// The multi VM group name.
  required final pulumi.Input<String> multiVmGroupName,

  /// The OS name associated with VM.
  final pulumi.Input<String?>? osName,

  /// The type of the OS on the VM.
  required final pulumi.Input<String> osType,

  /// The IP address of the primary network interface.
  required final pulumi.Input<String> primaryNicIpAddress,

  /// The process server Id.
  required final pulumi.Input<String> processServerId,

  /// The process server name.
  required final pulumi.Input<String> processServerName,

  /// The processor core count.
  required final pulumi.Input<int> processorCoreCount,

  /// The list of protected disks.
  final pulumi.Input<List<InMageRcmProtectedDiskDetailsResponse>?>?
  protectedDisks,

  /// The resync processed bytes. This includes sum of total bytes transferred and matched bytes on all selected disks in source VM.
  required final pulumi.Input<double> resyncProcessedBytes,

  /// The resync progress health.
  required final pulumi.Input<String> resyncProgressHealth,

  /// The resync progress percentage. This is calculated based on total bytes processed for all disks in the source VM.
  required final pulumi.Input<int> resyncProgressPercentage,

  /// A value indicating whether resync is required.
  required final pulumi.Input<String> resyncRequired,

  /// The resync state.
  required final pulumi.Input<String> resyncState,

  /// The resync transferred bytes from source VM to azure for all selected disks on source VM.
  required final pulumi.Input<double> resyncTransferredBytes,

  /// The run-as account Id.
  required final pulumi.Input<String> runAsAccountId,

  /// The tags for the seed managed disks.
  final pulumi.Input<List<UserCreatedResourceTagResponse>?>?
  seedManagedDiskTags,

  /// The SQL Server license type.
  final pulumi.Input<String?>? sqlServerLicenseType,

  /// The replication storage account ARM Id. This is applicable only for the blob based replication test hook.
  required final pulumi.Input<String> storageAccountId,

  /// A value indicating the inplace OS Upgrade version.
  final pulumi.Input<List<String>?>? supportedOSVersions,

  /// The target availability set Id.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The target boot diagnostics storage account ARM Id.
  final pulumi.Input<String?>? targetBootDiagnosticsStorageAccountId,

  /// The target generation.
  required final pulumi.Input<String> targetGeneration,

  /// The target location.
  final pulumi.Input<String?>? targetLocation,

  /// The tags for the target managed disks.
  final pulumi.Input<List<UserCreatedResourceTagResponse>?>?
  targetManagedDiskTags,

  /// The target network Id.
  final pulumi.Input<String?>? targetNetworkId,

  /// The tags for the target NICs.
  final pulumi.Input<List<UserCreatedResourceTagResponse>?>? targetNicTags,

  /// The target proximity placement group Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target resource group Id.
  final pulumi.Input<String?>? targetResourceGroupId,

  /// Target VM name.
  final pulumi.Input<String?>? targetVmName,

  /// The target VM security profile.
  final pulumi.Input<SecurityProfilePropertiesResponse?>?
  targetVmSecurityProfile,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<List<UserCreatedResourceTagResponse>?>? targetVmTags,

  /// The test network Id.
  final pulumi.Input<String?>? testNetworkId,

  /// The list of unprotected disks.
  final pulumi.Input<List<InMageRcmUnProtectedDiskDetailsResponse>?>?
  unprotectedDisks,

  /// The network details.
  final pulumi.Input<List<InMageRcmNicDetailsResponse>?>? vmNics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUpgradeAttemptToVersion': agentUpgradeAttemptToVersion,
      'agentUpgradeBlockingErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmAgentUpgradeBlockingErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            agentUpgradeBlockingErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmAgentUpgradeBlockingErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentUpgradeJobId': agentUpgradeJobId,
      'agentUpgradeState': agentUpgradeState,
      'allocatedMemoryInMB': allocatedMemoryInMB,
      'discoveredVmDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmDiscoveredProtectedVmDetailsResponse,
            Map<String, dynamic>
          >(discoveredVmDetails, (value) => value.toMap()),
      'discoveryType': discoveryType,
      'fabricDiscoveryMachineId': fabricDiscoveryMachineId,
      'failoverRecoveryPointId': failoverRecoveryPointId,
      'firmwareType': firmwareType,
      'initialReplicationProcessedBytes': initialReplicationProcessedBytes,
      'initialReplicationProgressHealth': initialReplicationProgressHealth,
      'initialReplicationProgressPercentage':
          initialReplicationProgressPercentage,
      'initialReplicationTransferredBytes': initialReplicationTransferredBytes,
      'instanceType': instanceType,
      'internalIdentifier': internalIdentifier,
      'isAgentRegistrationSuccessfulAfterFailover':
          isAgentRegistrationSuccessfulAfterFailover,
      'isLastUpgradeSuccessful': isLastUpgradeSuccessful,
      'lastAgentUpgradeErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmLastAgentUpgradeErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            lastAgentUpgradeErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmLastAgentUpgradeErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastAgentUpgradeType': lastAgentUpgradeType,
      'lastRecoveryPointId': lastRecoveryPointId,
      'lastRecoveryPointReceived': lastRecoveryPointReceived,
      'lastRpoCalculatedTime': lastRpoCalculatedTime,
      'lastRpoInSeconds': lastRpoInSeconds,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'mobilityAgentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmMobilityAgentDetailsResponse,
            Map<String, dynamic>
          >(mobilityAgentDetails, (value) => value.toMap()),
      'multiVmGroupName': multiVmGroupName,
      'osName': ?osName,
      'osType': osType,
      'primaryNicIpAddress': primaryNicIpAddress,
      'processServerId': processServerId,
      'processServerName': processServerName,
      'processorCoreCount': processorCoreCount,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resyncProcessedBytes': resyncProcessedBytes,
      'resyncProgressHealth': resyncProgressHealth,
      'resyncProgressPercentage': resyncProgressPercentage,
      'resyncRequired': resyncRequired,
      'resyncState': resyncState,
      'resyncTransferredBytes': resyncTransferredBytes,
      'runAsAccountId': runAsAccountId,
      'seedManagedDiskTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTagResponse>,
            List<Map<String, dynamic>>
          >(
            seedManagedDiskTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'storageAccountId': storageAccountId,
      'supportedOSVersions': ?supportedOSVersions,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetBootDiagnosticsStorageAccountId':
          ?targetBootDiagnosticsStorageAccountId,
      'targetGeneration': targetGeneration,
      'targetLocation': ?targetLocation,
      'targetManagedDiskTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTagResponse>,
            List<Map<String, dynamic>>
          >(
            targetManagedDiskTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetNetworkId': ?targetNetworkId,
      'targetNicTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTagResponse>,
            List<Map<String, dynamic>>
          >(
            targetNicTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetResourceGroupId': ?targetResourceGroupId,
      'targetVmName': ?targetVmName,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfilePropertiesResponse,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmSize': ?targetVmSize,
      'targetVmTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTagResponse>,
            List<Map<String, dynamic>>
          >(
            targetVmTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testNetworkId': ?testNetworkId,
      'unprotectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmUnProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            unprotectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmUnProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUpgradeAttemptToVersion: pulumi.decodeInput(
        map['agentUpgradeAttemptToVersion'],
        pulumi.decodeString,
      ),
      agentUpgradeBlockingErrorDetails: pulumi.decodeOptionalInput(
        map['agentUpgradeBlockingErrorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmAgentUpgradeBlockingErrorDetailsResponse.fromMap,
        ),
      ),
      agentUpgradeJobId: pulumi.decodeInput(
        map['agentUpgradeJobId'],
        pulumi.decodeString,
      ),
      agentUpgradeState: pulumi.decodeInput(
        map['agentUpgradeState'],
        pulumi.decodeString,
      ),
      allocatedMemoryInMB: pulumi.decodeInput(
        map['allocatedMemoryInMB'],
        pulumi.decodeNumber,
      ),
      discoveredVmDetails: pulumi.decodeOptionalObjectInput(
        map['discoveredVmDetails'],
        InMageRcmDiscoveredProtectedVmDetailsResponse.fromMap,
      ),
      discoveryType: pulumi.decodeInput(
        map['discoveryType'],
        pulumi.decodeString,
      ),
      fabricDiscoveryMachineId: pulumi.decodeInput(
        map['fabricDiscoveryMachineId'],
        pulumi.decodeString,
      ),
      failoverRecoveryPointId: pulumi.decodeInput(
        map['failoverRecoveryPointId'],
        pulumi.decodeString,
      ),
      firmwareType: pulumi.decodeInput(
        map['firmwareType'],
        pulumi.decodeString,
      ),
      initialReplicationProcessedBytes: pulumi.decodeInput(
        map['initialReplicationProcessedBytes'],
        pulumi.decodeNumber,
      ),
      initialReplicationProgressHealth: pulumi.decodeInput(
        map['initialReplicationProgressHealth'],
        pulumi.decodeString,
      ),
      initialReplicationProgressPercentage: pulumi.decodeInput(
        map['initialReplicationProgressPercentage'],
        pulumi.decodeInt,
      ),
      initialReplicationTransferredBytes: pulumi.decodeInput(
        map['initialReplicationTransferredBytes'],
        pulumi.decodeNumber,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      internalIdentifier: pulumi.decodeInput(
        map['internalIdentifier'],
        pulumi.decodeString,
      ),
      isAgentRegistrationSuccessfulAfterFailover: pulumi.decodeInput(
        map['isAgentRegistrationSuccessfulAfterFailover'],
        pulumi.decodeBool,
      ),
      isLastUpgradeSuccessful: pulumi.decodeInput(
        map['isLastUpgradeSuccessful'],
        pulumi.decodeString,
      ),
      lastAgentUpgradeErrorDetails: pulumi.decodeOptionalInput(
        map['lastAgentUpgradeErrorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmLastAgentUpgradeErrorDetailsResponse.fromMap,
        ),
      ),
      lastAgentUpgradeType: pulumi.decodeInput(
        map['lastAgentUpgradeType'],
        pulumi.decodeString,
      ),
      lastRecoveryPointId: pulumi.decodeInput(
        map['lastRecoveryPointId'],
        pulumi.decodeString,
      ),
      lastRecoveryPointReceived: pulumi.decodeInput(
        map['lastRecoveryPointReceived'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      lastRpoInSeconds: pulumi.decodeInput(
        map['lastRpoInSeconds'],
        pulumi.decodeNumber,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      linuxLicenseType: pulumi.decodeOptionalInput(
        map['linuxLicenseType'],
        pulumi.decodeString,
      ),
      mobilityAgentDetails: pulumi.decodeOptionalObjectInput(
        map['mobilityAgentDetails'],
        InMageRcmMobilityAgentDetailsResponse.fromMap,
      ),
      multiVmGroupName: pulumi.decodeInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeOptionalInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      primaryNicIpAddress: pulumi.decodeInput(
        map['primaryNicIpAddress'],
        pulumi.decodeString,
      ),
      processServerId: pulumi.decodeInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      processServerName: pulumi.decodeInput(
        map['processServerName'],
        pulumi.decodeString,
      ),
      processorCoreCount: pulumi.decodeInput(
        map['processorCoreCount'],
        pulumi.decodeInt,
      ),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      resyncProcessedBytes: pulumi.decodeInput(
        map['resyncProcessedBytes'],
        pulumi.decodeNumber,
      ),
      resyncProgressHealth: pulumi.decodeInput(
        map['resyncProgressHealth'],
        pulumi.decodeString,
      ),
      resyncProgressPercentage: pulumi.decodeInput(
        map['resyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      resyncRequired: pulumi.decodeInput(
        map['resyncRequired'],
        pulumi.decodeString,
      ),
      resyncState: pulumi.decodeInput(map['resyncState'], pulumi.decodeString),
      resyncTransferredBytes: pulumi.decodeInput(
        map['resyncTransferredBytes'],
        pulumi.decodeNumber,
      ),
      runAsAccountId: pulumi.decodeInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      seedManagedDiskTags: pulumi.decodeOptionalInput(
        map['seedManagedDiskTags'],
        (value) => pulumi.decodeObjectList(
          value,
          UserCreatedResourceTagResponse.fromMap,
        ),
      ),
      sqlServerLicenseType: pulumi.decodeOptionalInput(
        map['sqlServerLicenseType'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      supportedOSVersions: pulumi.decodeOptionalInput(
        map['supportedOSVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetAvailabilitySetId: pulumi.decodeOptionalInput(
        map['targetAvailabilitySetId'],
        pulumi.decodeString,
      ),
      targetAvailabilityZone: pulumi.decodeOptionalInput(
        map['targetAvailabilityZone'],
        pulumi.decodeString,
      ),
      targetBootDiagnosticsStorageAccountId: pulumi.decodeOptionalInput(
        map['targetBootDiagnosticsStorageAccountId'],
        pulumi.decodeString,
      ),
      targetGeneration: pulumi.decodeInput(
        map['targetGeneration'],
        pulumi.decodeString,
      ),
      targetLocation: pulumi.decodeOptionalInput(
        map['targetLocation'],
        pulumi.decodeString,
      ),
      targetManagedDiskTags: pulumi.decodeOptionalInput(
        map['targetManagedDiskTags'],
        (value) => pulumi.decodeObjectList(
          value,
          UserCreatedResourceTagResponse.fromMap,
        ),
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) => pulumi.decodeObjectList(
          value,
          UserCreatedResourceTagResponse.fromMap,
        ),
      ),
      targetProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['targetProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      targetResourceGroupId: pulumi.decodeOptionalInput(
        map['targetResourceGroupId'],
        pulumi.decodeString,
      ),
      targetVmName: pulumi.decodeOptionalInput(
        map['targetVmName'],
        pulumi.decodeString,
      ),
      targetVmSecurityProfile: pulumi.decodeOptionalObjectInput(
        map['targetVmSecurityProfile'],
        SecurityProfilePropertiesResponse.fromMap,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeObjectList(
          value,
          UserCreatedResourceTagResponse.fromMap,
        ),
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
      unprotectedDisks: pulumi.decodeOptionalInput(
        map['unprotectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmUnProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) =>
            pulumi.decodeObjectList(value, InMageRcmNicDetailsResponse.fromMap),
      ),
    );
  }
}
