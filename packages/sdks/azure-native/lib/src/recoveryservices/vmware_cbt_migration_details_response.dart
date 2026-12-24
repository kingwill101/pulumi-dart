// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_monitoring_details_response.dart';
import 'gateway_operation_details_response.dart';
import 'vmware_cbt_nic_details_response.dart';
import 'vmware_cbt_protected_disk_details_response.dart';
import 'vmware_cbt_security_profile_properties_response.dart';

/// VMwareCbt provider specific settings.
class const VMwareCbtMigrationDetailsResponse({
  /// A value indicating the appliance monitoring details.
  required final pulumi.Input<ApplianceMonitoringDetailsResponse>
  applianceMonitoringDetails,

  /// The confidential VM key vault Id for ADE installation.
  final pulumi.Input<String?>? confidentialVmKeyVaultId,

  /// The data mover run as account Id.
  required final pulumi.Input<String> dataMoverRunAsAccountId,

  /// The delta sync progress percentage.
  required final pulumi.Input<int> deltaSyncProgressPercentage,

  /// The delta sync retry count.
  required final pulumi.Input<double> deltaSyncRetryCount,

  /// The firmware type.
  required final pulumi.Input<String> firmwareType,

  /// A value indicating the gateway operation details.
  required final pulumi.Input<GatewayOperationDetailsResponse>
  gatewayOperationDetails,

  /// The initial seeding progress percentage.
  required final pulumi.Input<int> initialSeedingProgressPercentage,

  /// The initial seeding retry count.
  required final pulumi.Input<double> initialSeedingRetryCount,

  /// Gets the instance type.
  /// Expected value is 'VMwareCbt'.
  required final pulumi.Input<String> instanceType,

  /// A value indicating whether checksum resync cycle is in progress.
  required final pulumi.Input<String> isCheckSumResyncCycle,

  /// The last recovery point Id.
  required final pulumi.Input<String> lastRecoveryPointId,

  /// The last recovery point received time.
  required final pulumi.Input<String> lastRecoveryPointReceived,

  /// License Type of the VM to be used.
  final pulumi.Input<String?>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<String?>? linuxLicenseType,

  /// The migration progress percentage.
  required final pulumi.Input<int> migrationProgressPercentage,

  /// The recovery point Id to which the VM was migrated.
  required final pulumi.Input<String> migrationRecoveryPointId,

  /// A value indicating the SRS operation name.
  required final pulumi.Input<String> operationName,

  /// The name of the OS on the VM.
  required final pulumi.Input<String> osName,

  /// The type of the OS on the VM.
  required final pulumi.Input<String> osType,

  /// A value indicating whether auto resync is to be done.
  final pulumi.Input<String?>? performAutoResync,

  /// The list of protected disks.
  final pulumi.Input<List<VMwareCbtProtectedDiskDetailsResponse>?>?
  protectedDisks,

  /// The resume progress percentage.
  required final pulumi.Input<int> resumeProgressPercentage,

  /// The resume retry count.
  required final pulumi.Input<double> resumeRetryCount,

  /// The resync progress percentage.
  required final pulumi.Input<int> resyncProgressPercentage,

  /// A value indicating whether resync is required.
  required final pulumi.Input<String> resyncRequired,

  /// The resync retry count.
  required final pulumi.Input<double> resyncRetryCount,

  /// The resync state.
  required final pulumi.Input<String> resyncState,

  /// The tags for the seed disks.
  final pulumi.Input<Map<String, String>?>? seedDiskTags,

  /// The snapshot run as account Id.
  required final pulumi.Input<String> snapshotRunAsAccountId,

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

  /// The tags for the target disks.
  final pulumi.Input<Map<String, String>?>? targetDiskTags,

  /// The target generation.
  required final pulumi.Input<String> targetGeneration,

  /// The target location.
  required final pulumi.Input<String> targetLocation,

  /// The target network Id.
  final pulumi.Input<String?>? targetNetworkId,

  /// The tags for the target NICs.
  final pulumi.Input<Map<String, String>?>? targetNicTags,

  /// The target proximity placement group Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target resource group Id.
  final pulumi.Input<String?>? targetResourceGroupId,

  /// Target VM name.
  final pulumi.Input<String?>? targetVmName,

  /// The target VM security profile.
  final pulumi.Input<VMwareCbtSecurityProfilePropertiesResponse?>?
  targetVmSecurityProfile,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,

  /// The test network Id.
  final pulumi.Input<String?>? testNetworkId,

  /// The network details.
  final pulumi.Input<List<VMwareCbtNicDetailsResponse>?>? vmNics,

  /// The ARM Id of the VM discovered in VMware.
  required final pulumi.Input<String> vmwareMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceMonitoringDetails':
          pulumi.Input.mapInputValue<
            ApplianceMonitoringDetailsResponse,
            Map<String, dynamic>
          >(applianceMonitoringDetails, (value) => value.toMap()),
      'confidentialVmKeyVaultId': ?confidentialVmKeyVaultId,
      'dataMoverRunAsAccountId': dataMoverRunAsAccountId,
      'deltaSyncProgressPercentage': deltaSyncProgressPercentage,
      'deltaSyncRetryCount': deltaSyncRetryCount,
      'firmwareType': firmwareType,
      'gatewayOperationDetails':
          pulumi.Input.mapInputValue<
            GatewayOperationDetailsResponse,
            Map<String, dynamic>
          >(gatewayOperationDetails, (value) => value.toMap()),
      'initialSeedingProgressPercentage': initialSeedingProgressPercentage,
      'initialSeedingRetryCount': initialSeedingRetryCount,
      'instanceType': instanceType,
      'isCheckSumResyncCycle': isCheckSumResyncCycle,
      'lastRecoveryPointId': lastRecoveryPointId,
      'lastRecoveryPointReceived': lastRecoveryPointReceived,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'migrationProgressPercentage': migrationProgressPercentage,
      'migrationRecoveryPointId': migrationRecoveryPointId,
      'operationName': operationName,
      'osName': osName,
      'osType': osType,
      'performAutoResync': ?performAutoResync,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareCbtProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareCbtProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resumeProgressPercentage': resumeProgressPercentage,
      'resumeRetryCount': resumeRetryCount,
      'resyncProgressPercentage': resyncProgressPercentage,
      'resyncRequired': resyncRequired,
      'resyncRetryCount': resyncRetryCount,
      'resyncState': resyncState,
      'seedDiskTags': ?seedDiskTags,
      'snapshotRunAsAccountId': snapshotRunAsAccountId,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'storageAccountId': storageAccountId,
      'supportedOSVersions': ?supportedOSVersions,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetBootDiagnosticsStorageAccountId':
          ?targetBootDiagnosticsStorageAccountId,
      'targetDiskTags': ?targetDiskTags,
      'targetGeneration': targetGeneration,
      'targetLocation': targetLocation,
      'targetNetworkId': ?targetNetworkId,
      'targetNicTags': ?targetNicTags,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetResourceGroupId': ?targetResourceGroupId,
      'targetVmName': ?targetVmName,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareCbtSecurityProfilePropertiesResponse,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmSize': ?targetVmSize,
      'targetVmTags': ?targetVmTags,
      'testNetworkId': ?testNetworkId,
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareCbtNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareCbtNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmwareMachineId': vmwareMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceMonitoringDetails: pulumi.decodeObjectInput(
        map['applianceMonitoringDetails'],
        ApplianceMonitoringDetailsResponse.fromMap,
      ),
      confidentialVmKeyVaultId: pulumi.decodeOptionalInput(
        map['confidentialVmKeyVaultId'],
        pulumi.decodeString,
      ),
      dataMoverRunAsAccountId: pulumi.decodeInput(
        map['dataMoverRunAsAccountId'],
        pulumi.decodeString,
      ),
      deltaSyncProgressPercentage: pulumi.decodeInput(
        map['deltaSyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      deltaSyncRetryCount: pulumi.decodeInput(
        map['deltaSyncRetryCount'],
        pulumi.decodeNumber,
      ),
      firmwareType: pulumi.decodeInput(
        map['firmwareType'],
        pulumi.decodeString,
      ),
      gatewayOperationDetails: pulumi.decodeObjectInput(
        map['gatewayOperationDetails'],
        GatewayOperationDetailsResponse.fromMap,
      ),
      initialSeedingProgressPercentage: pulumi.decodeInput(
        map['initialSeedingProgressPercentage'],
        pulumi.decodeInt,
      ),
      initialSeedingRetryCount: pulumi.decodeInput(
        map['initialSeedingRetryCount'],
        pulumi.decodeNumber,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      isCheckSumResyncCycle: pulumi.decodeInput(
        map['isCheckSumResyncCycle'],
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
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      linuxLicenseType: pulumi.decodeOptionalInput(
        map['linuxLicenseType'],
        pulumi.decodeString,
      ),
      migrationProgressPercentage: pulumi.decodeInput(
        map['migrationProgressPercentage'],
        pulumi.decodeInt,
      ),
      migrationRecoveryPointId: pulumi.decodeInput(
        map['migrationRecoveryPointId'],
        pulumi.decodeString,
      ),
      operationName: pulumi.decodeInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      performAutoResync: pulumi.decodeOptionalInput(
        map['performAutoResync'],
        pulumi.decodeString,
      ),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareCbtProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      resumeProgressPercentage: pulumi.decodeInput(
        map['resumeProgressPercentage'],
        pulumi.decodeInt,
      ),
      resumeRetryCount: pulumi.decodeInput(
        map['resumeRetryCount'],
        pulumi.decodeNumber,
      ),
      resyncProgressPercentage: pulumi.decodeInput(
        map['resyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      resyncRequired: pulumi.decodeInput(
        map['resyncRequired'],
        pulumi.decodeString,
      ),
      resyncRetryCount: pulumi.decodeInput(
        map['resyncRetryCount'],
        pulumi.decodeNumber,
      ),
      resyncState: pulumi.decodeInput(map['resyncState'], pulumi.decodeString),
      seedDiskTags: pulumi.decodeOptionalInput(
        map['seedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      snapshotRunAsAccountId: pulumi.decodeInput(
        map['snapshotRunAsAccountId'],
        pulumi.decodeString,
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
      targetDiskTags: pulumi.decodeOptionalInput(
        map['targetDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetGeneration: pulumi.decodeInput(
        map['targetGeneration'],
        pulumi.decodeString,
      ),
      targetLocation: pulumi.decodeInput(
        map['targetLocation'],
        pulumi.decodeString,
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
        VMwareCbtSecurityProfilePropertiesResponse.fromMap,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) =>
            pulumi.decodeObjectList(value, VMwareCbtNicDetailsResponse.fromMap),
      ),
      vmwareMachineId: pulumi.decodeInput(
        map['vmwareMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
