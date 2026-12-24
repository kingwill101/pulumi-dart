// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_replicated_vm_managed_disk.dart';
import 'vmware_replicated_vm_network_interface.dart';

/// {@template pulumi_siterecovery_vmware_replicated_vm_vmware_replicated_vm_args_doc}
/// The set of arguments for VmwareReplicatedVm.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_vmware_replicated_vm_vmware_replicated_vm_args_doc}
class const VmwareReplicatedVmArgs({
  /// The name of VMWare appliance which handles the replication. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applianceName,

  /// The ID of the stroage account that should be used for logging during replication.
  ///
  /// &gt; **Note:** Only standard types of storage accounts are allowed.
  ///
  /// &gt; **Note:** Only one of `defaultLogStorageAccountId` or `managedDisk` must be specified.
  ///
  /// &gt; **Note:** Changing `defaultLogStorageAccountId` forces a new resource to be created. But removing it does not.
  ///
  /// &gt; **Note:** When `defaultLogStorageAccountId` co-exist with `managedDisk`, the value of `defaultLogStorageAccountId` must be as same as `logStorageAccountId` of every `managedDisk` or it forces a new resource to be created.
  final pulumi.Input<String?>? defaultLogStorageAccountId,

  /// The type of storage account that should be used for recovery disks when a failover is done. Possible values are `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS`, `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS` and `UltraSSD_LRS`.
  ///
  /// &gt; **Note:** Only one of `defaultRecoveryDiskType` or `managedDisk` must be specified.
  ///
  /// &gt; **Note:** Changing `defaultRecoveryDiskType` forces a new resource to be created. But removing it does not.
  ///
  /// &gt; **Note:** When `defaultRecoveryDiskType` co-exist with `managedDisk`, the value of `defaultRecoveryDiskType` must be as same as `targetDiskType` of every `managedDisk` or it forces a new resource to be created.
  final pulumi.Input<String?>? defaultRecoveryDiskType,

  /// The ID of the default Disk Encryption Set that should be used for the disks when a failover is done.
  ///
  /// &gt; **Note:** Changing `defaultTargetDiskEncryptionSetId` forces a new resource to be created. But removing it does not.
  ///
  /// &gt; **Note:** When `defaultTargetDiskEncryptionSetId` co-exist with `managedDisk`, the value of `defaultTargetDiskEncryptionSetId` must be as same as `targetDiskEncryptionSetId` of every `managedDisk` or it forces a new resource to be created.
  final pulumi.Input<String?>? defaultTargetDiskEncryptionSetId,

  /// The license type of the VM. Possible values are `NoLicenseType`, `NotSpecified` and `WindowsServer`. Defaults to `NotSpecified`.
  final pulumi.Input<String?>? licenseType,

  /// One or more `managedDisk` block as defined below. It's available only if mobility service is already installed on the source VM.
  ///
  /// &gt; **Note:** A replicated VM could be created without `managedDisk` block, once the block has been specified, changing it expect removing it forces a new resource to be created.
  final pulumi.Input<List<VmwareReplicatedVmManagedDisk>?>? managedDisks,

  /// Name of group in which all machines will replicate together and have shared crash consistent and app-consistent recovery points when failed over.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The name of the replicated VM. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `networkInterface` block as defined below.
  final pulumi.Input<List<VmwareReplicatedVmNetworkInterface>?>?
  networkInterfaces,

  /// The name of the credential to access the source VM. Changing this forces a new resource to be created. More information about the credentials could be found [here](https://learn.microsoft.com/en-us/azure/site-recovery/deploy-vmware-azure-replication-appliance-modernized).
  required final pulumi.Input<String> physicalServerCredentialName,

  /// The ID of the policy to use for this replicated VM.
  required final pulumi.Input<String> recoveryReplicationPolicyId,

  /// The ID of the Recovery Services Vault where the replicated VM is created.
  required final pulumi.Input<String> recoveryVaultId,

  /// The name of the source VM in VMWare. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceVmName,

  /// The ID of availability set that the new VM should belong to when a failover is done.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// The ID of the storage account that should be used for boot diagnostics when a failover is done.
  final pulumi.Input<String?>? targetBootDiagnosticsStorageAccountId,

  /// The ID of network to use when a failover is done.
  ///
  /// &gt; **Note:** `targetNetworkId` is required when `networkInterface` is specified.
  final pulumi.Input<String?>? targetNetworkId,

  /// The ID of Proximity Placement Group the new VM should belong to when a failover is done.
  ///
  /// &gt; **Note:** Only one of `targetAvailabilitySetId` or `targetZone` can be specified.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The ID of resource group where the VM should be created when a failover is done.
  required final pulumi.Input<String> targetResourceGroupId,

  /// Name of the VM that should be created when a failover is done. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetVmName,

  /// Size of the VM that should be created when a failover is done, such as `Standard_F2`. If it's not specified, it will automatically be set by detecting the source VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// Specifies the Availability Zone where the Failover VM should exist.
  final pulumi.Input<String?>? targetZone,

  /// The ID of network to use when a test failover is done.
  final pulumi.Input<String?>? testNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceName': applianceName,
      'defaultLogStorageAccountId': ?defaultLogStorageAccountId,
      'defaultRecoveryDiskType': ?defaultRecoveryDiskType,
      'defaultTargetDiskEncryptionSetId': ?defaultTargetDiskEncryptionSetId,
      'licenseType': ?licenseType,
      'managedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareReplicatedVmManagedDisk>,
            List<Map<String, dynamic>>
          >(
            managedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareReplicatedVmManagedDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiVmGroupName': ?multiVmGroupName,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareReplicatedVmNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareReplicatedVmNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'physicalServerCredentialName': physicalServerCredentialName,
      'recoveryReplicationPolicyId': recoveryReplicationPolicyId,
      'recoveryVaultId': recoveryVaultId,
      'sourceVmName': sourceVmName,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetBootDiagnosticsStorageAccountId':
          ?targetBootDiagnosticsStorageAccountId,
      'targetNetworkId': ?targetNetworkId,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetVmName': targetVmName,
      'targetVmSize': ?targetVmSize,
      'targetZone': ?targetZone,
      'testNetworkId': ?testNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceName: pulumi.decodeInput(
        map['applianceName'],
        pulumi.decodeString,
      ),
      defaultLogStorageAccountId: pulumi.decodeOptionalInput(
        map['defaultLogStorageAccountId'],
        pulumi.decodeString,
      ),
      defaultRecoveryDiskType: pulumi.decodeOptionalInput(
        map['defaultRecoveryDiskType'],
        pulumi.decodeString,
      ),
      defaultTargetDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['defaultTargetDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      managedDisks: pulumi.decodeOptionalInput(
        map['managedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VmwareReplicatedVmManagedDisk.fromMap,
        ),
      ),
      multiVmGroupName: pulumi.decodeOptionalInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          VmwareReplicatedVmNetworkInterface.fromMap,
        ),
      ),
      physicalServerCredentialName: pulumi.decodeInput(
        map['physicalServerCredentialName'],
        pulumi.decodeString,
      ),
      recoveryReplicationPolicyId: pulumi.decodeInput(
        map['recoveryReplicationPolicyId'],
        pulumi.decodeString,
      ),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      sourceVmName: pulumi.decodeInput(
        map['sourceVmName'],
        pulumi.decodeString,
      ),
      targetAvailabilitySetId: pulumi.decodeOptionalInput(
        map['targetAvailabilitySetId'],
        pulumi.decodeString,
      ),
      targetBootDiagnosticsStorageAccountId: pulumi.decodeOptionalInput(
        map['targetBootDiagnosticsStorageAccountId'],
        pulumi.decodeString,
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['targetProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      targetResourceGroupId: pulumi.decodeInput(
        map['targetResourceGroupId'],
        pulumi.decodeString,
      ),
      targetVmName: pulumi.decodeInput(
        map['targetVmName'],
        pulumi.decodeString,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetZone: pulumi.decodeOptionalInput(
        map['targetZone'],
        pulumi.decodeString,
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
