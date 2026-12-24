// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_vm_disk_details_response.dart';
import 'hyper_vreplica_azure_managed_disk_details_response.dart';
import 'initial_replication_details_response.dart';
import 'osdetails_response.dart';
import 'osupgrade_supported_versions_response.dart';
import 'security_profile_properties_response.dart';
import 'vmnic_details_response.dart';

/// Hyper V Replica Azure provider specific settings.
class const HyperVReplicaAzureReplicationDetailsResponse({
  /// A value indicating all available inplace OS Upgrade configurations.
  final pulumi.Input<List<OSUpgradeSupportedVersionsResponse>?>?
  allAvailableOSUpgradeConfigurations,

  /// Azure VM Disk details.
  final pulumi.Input<List<AzureVmDiskDetailsResponse>?>? azureVmDiskDetails,

  /// The selected option to enable RDP\SSH on target vm after failover. String value of SrsDataContract.EnableRDPOnTargetOption enum.
  final pulumi.Input<String?>? enableRdpOnTargetOption,

  /// The encryption info.
  final pulumi.Input<String?>? encryption,

  /// Initial replication details.
  final pulumi.Input<InitialReplicationDetailsResponse?>?
  initialReplicationDetails,

  /// Gets the Instance type.
  /// Expected value is 'HyperVReplicaAzure'.
  required final pulumi.Input<String> instanceType,

  /// The last recovery point received time.
  required final pulumi.Input<String> lastRecoveryPointReceived,

  /// The Last replication time.
  final pulumi.Input<String?>? lastReplicatedTime,

  /// The last RPO calculated time.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// License Type of the VM to be used.
  final pulumi.Input<String?>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<String?>? linuxLicenseType,

  /// The operating system info.
  final pulumi.Input<OSDetailsResponse?>? oSDetails,

  /// The list of protected managed disks.
  final pulumi.Input<List<HyperVReplicaAzureManagedDiskDetailsResponse>?>?
  protectedManagedDisks,

  /// The recovery availability set Id.
  final pulumi.Input<String?>? recoveryAvailabilitySetId,

  /// The ARM id of the log storage account used for replication. This will be set to null if no log storage account was provided during enable protection.
  final pulumi.Input<String?>? recoveryAzureLogStorageAccountId,

  /// The target resource group Id.
  final pulumi.Input<String?>? recoveryAzureResourceGroupId,

  /// The recovery Azure storage account.
  final pulumi.Input<String?>? recoveryAzureStorageAccount,

  /// The Recovery Azure VM size.
  final pulumi.Input<String?>? recoveryAzureVMSize,

  /// Recovery Azure given name.
  final pulumi.Input<String?>? recoveryAzureVmName,

  /// Last RPO value.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The tags for the seed managed disks.
  final pulumi.Input<Map<String, String>?>? seedManagedDiskTags,

  /// The selected recovery azure network Id.
  final pulumi.Input<String?>? selectedRecoveryAzureNetworkId,

  /// The selected source nic Id which will be used as the primary nic during failover.
  final pulumi.Input<String?>? selectedSourceNicId,

  /// The CPU count of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmCpuCount,

  /// The RAM size of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmRamSizeInMB,

  /// The SQL Server license type.
  final pulumi.Input<String?>? sqlServerLicenseType,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The tags for the target managed disks.
  final pulumi.Input<Map<String, String>?>? targetManagedDiskTags,

  /// The tags for the target NICs.
  final pulumi.Input<Map<String, String>?>? targetNicTags,

  /// The target proximity placement group Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target VM security profile.
  final pulumi.Input<SecurityProfilePropertiesResponse?>?
  targetVmSecurityProfile,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,

  /// A value indicating whether managed disks should be used during failover.
  final pulumi.Input<String?>? useManagedDisks,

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
      'azureVmDiskDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureVmDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            azureVmDiskDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AzureVmDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableRdpOnTargetOption': ?enableRdpOnTargetOption,
      'encryption': ?encryption,
      'initialReplicationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InitialReplicationDetailsResponse,
            Map<String, dynamic>
          >(initialReplicationDetails, (value) => value.toMap()),
      'instanceType': instanceType,
      'lastRecoveryPointReceived': lastRecoveryPointReceived,
      'lastReplicatedTime': ?lastReplicatedTime,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'oSDetails':
          ?pulumi.Input.mapOptionalInputValue<
            OSDetailsResponse,
            Map<String, dynamic>
          >(oSDetails, (value) => value.toMap()),
      'protectedManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperVReplicaAzureManagedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  HyperVReplicaAzureManagedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryAvailabilitySetId': ?recoveryAvailabilitySetId,
      'recoveryAzureLogStorageAccountId': ?recoveryAzureLogStorageAccountId,
      'recoveryAzureResourceGroupId': ?recoveryAzureResourceGroupId,
      'recoveryAzureStorageAccount': ?recoveryAzureStorageAccount,
      'recoveryAzureVMSize': ?recoveryAzureVMSize,
      'recoveryAzureVmName': ?recoveryAzureVmName,
      'rpoInSeconds': ?rpoInSeconds,
      'seedManagedDiskTags': ?seedManagedDiskTags,
      'selectedRecoveryAzureNetworkId': ?selectedRecoveryAzureNetworkId,
      'selectedSourceNicId': ?selectedSourceNicId,
      'sourceVmCpuCount': ?sourceVmCpuCount,
      'sourceVmRamSizeInMB': ?sourceVmRamSizeInMB,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetManagedDiskTags': ?targetManagedDiskTags,
      'targetNicTags': ?targetNicTags,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfilePropertiesResponse,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmTags': ?targetVmTags,
      'useManagedDisks': ?useManagedDisks,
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
      allAvailableOSUpgradeConfigurations: pulumi.decodeOptionalInput(
        map['allAvailableOSUpgradeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OSUpgradeSupportedVersionsResponse.fromMap,
        ),
      ),
      azureVmDiskDetails: pulumi.decodeOptionalInput(
        map['azureVmDiskDetails'],
        (value) =>
            pulumi.decodeObjectList(value, AzureVmDiskDetailsResponse.fromMap),
      ),
      enableRdpOnTargetOption: pulumi.decodeOptionalInput(
        map['enableRdpOnTargetOption'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeString,
      ),
      initialReplicationDetails: pulumi.decodeOptionalObjectInput(
        map['initialReplicationDetails'],
        InitialReplicationDetailsResponse.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lastRecoveryPointReceived: pulumi.decodeInput(
        map['lastRecoveryPointReceived'],
        pulumi.decodeString,
      ),
      lastReplicatedTime: pulumi.decodeOptionalInput(
        map['lastReplicatedTime'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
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
      oSDetails: pulumi.decodeOptionalObjectInput(
        map['oSDetails'],
        OSDetailsResponse.fromMap,
      ),
      protectedManagedDisks: pulumi.decodeOptionalInput(
        map['protectedManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperVReplicaAzureManagedDiskDetailsResponse.fromMap,
        ),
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
      recoveryAzureVMSize: pulumi.decodeOptionalInput(
        map['recoveryAzureVMSize'],
        pulumi.decodeString,
      ),
      recoveryAzureVmName: pulumi.decodeOptionalInput(
        map['recoveryAzureVmName'],
        pulumi.decodeString,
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
      targetVmSecurityProfile: pulumi.decodeOptionalObjectInput(
        map['targetVmSecurityProfile'],
        SecurityProfilePropertiesResponse.fromMap,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useManagedDisks: pulumi.decodeOptionalInput(
        map['useManagedDisks'],
        pulumi.decodeString,
      ),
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
