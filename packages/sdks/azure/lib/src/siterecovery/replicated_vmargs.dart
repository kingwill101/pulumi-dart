// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicated_vmmanaged_disk.dart';
import 'replicated_vmnetwork_interface.dart';
import 'replicated_vmunmanaged_disk.dart';

/// {@template pulumi_siterecovery_replicated_vm_replicated_vmargs_doc}
/// The set of arguments for ReplicatedVM.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_replicated_vm_replicated_vmargs_doc}
class const ReplicatedVMArgs({
  /// One or more `managedDisk` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<ReplicatedVMManagedDisk>?>? managedDisks,

  /// Name of group in which all machines will replicate together and have shared crash consistent and app-consistent recovery points when failed over.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The name of the replication for the replicated VM. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `networkInterface` block as defined below.
  final pulumi.Input<List<ReplicatedVMNetworkInterface>?>? networkInterfaces,

  /// Id of the policy to use for this replicated vm. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryReplicationPolicyId,

  /// The name of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// Name of the resource group where the vault that should be updated is located. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of fabric that should contain this replication. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceRecoveryFabricName,

  /// Name of the protection container to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceRecoveryProtectionContainerName,

  /// Id of the VM to replicate Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceVmId,

  /// Id of availability set that the new VM should belong to when a failover is done.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// Id of the storage account which the new VM should used for boot diagnostic when a failover is done.
  final pulumi.Input<String?>? targetBootDiagnosticStorageAccountId,

  /// Id of the Capacity reservation group where the new VM should belong to when a failover is done.
  final pulumi.Input<String?>? targetCapacityReservationGroupId,

  /// Specifies the Edge Zone within the Azure Region where this Managed Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetEdgeZone,

  /// Network to use when a failover is done (recommended to set if any networkInterface is configured for failover).
  final pulumi.Input<String?>? targetNetworkId,

  /// Id of Proximity Placement Group the new VM should belong to when a failover is done.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// Id of fabric where the VM replication should be handled when a failover is done. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetRecoveryFabricId,

  /// Id of protection container where the VM replication should be created when a failover is done. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetRecoveryProtectionContainerId,

  /// Id of resource group where the VM should be created when a failover is done. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetResourceGroupId,

  /// Id of the Virtual Machine Scale Set which the new Vm should belong to when a failover is done.
  final pulumi.Input<String?>? targetVirtualMachineScaleSetId,

  /// Specifies the size the Virtual Machine should have.
  final pulumi.Input<String?>? targetVirtualMachineSize,

  /// Specifies the Availability Zone where the Failover VM should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetZone,

  /// Network to use when a test failover is done.
  final pulumi.Input<String?>? testNetworkId,

  /// One or more `unmanagedDisk` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<ReplicatedVMUnmanagedDisk>?>? unmanagedDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicatedVMManagedDisk>,
            List<Map<String, dynamic>>
          >(
            managedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatedVMManagedDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiVmGroupName': ?multiVmGroupName,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicatedVMNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatedVMNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryReplicationPolicyId': recoveryReplicationPolicyId,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'sourceRecoveryFabricName': sourceRecoveryFabricName,
      'sourceRecoveryProtectionContainerName':
          sourceRecoveryProtectionContainerName,
      'sourceVmId': sourceVmId,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetBootDiagnosticStorageAccountId':
          ?targetBootDiagnosticStorageAccountId,
      'targetCapacityReservationGroupId': ?targetCapacityReservationGroupId,
      'targetEdgeZone': ?targetEdgeZone,
      'targetNetworkId': ?targetNetworkId,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetRecoveryFabricId': targetRecoveryFabricId,
      'targetRecoveryProtectionContainerId':
          targetRecoveryProtectionContainerId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetVirtualMachineScaleSetId': ?targetVirtualMachineScaleSetId,
      'targetVirtualMachineSize': ?targetVirtualMachineSize,
      'targetZone': ?targetZone,
      'testNetworkId': ?testNetworkId,
      'unmanagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicatedVMUnmanagedDisk>,
            List<Map<String, dynamic>>
          >(
            unmanagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicatedVMUnmanagedDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedDisks: pulumi.decodeOptionalInput(
        map['managedDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ReplicatedVMManagedDisk.fromMap),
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
          ReplicatedVMNetworkInterface.fromMap,
        ),
      ),
      recoveryReplicationPolicyId: pulumi.decodeInput(
        map['recoveryReplicationPolicyId'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceRecoveryFabricName: pulumi.decodeInput(
        map['sourceRecoveryFabricName'],
        pulumi.decodeString,
      ),
      sourceRecoveryProtectionContainerName: pulumi.decodeInput(
        map['sourceRecoveryProtectionContainerName'],
        pulumi.decodeString,
      ),
      sourceVmId: pulumi.decodeInput(map['sourceVmId'], pulumi.decodeString),
      targetAvailabilitySetId: pulumi.decodeOptionalInput(
        map['targetAvailabilitySetId'],
        pulumi.decodeString,
      ),
      targetBootDiagnosticStorageAccountId: pulumi.decodeOptionalInput(
        map['targetBootDiagnosticStorageAccountId'],
        pulumi.decodeString,
      ),
      targetCapacityReservationGroupId: pulumi.decodeOptionalInput(
        map['targetCapacityReservationGroupId'],
        pulumi.decodeString,
      ),
      targetEdgeZone: pulumi.decodeOptionalInput(
        map['targetEdgeZone'],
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
      targetRecoveryFabricId: pulumi.decodeInput(
        map['targetRecoveryFabricId'],
        pulumi.decodeString,
      ),
      targetRecoveryProtectionContainerId: pulumi.decodeInput(
        map['targetRecoveryProtectionContainerId'],
        pulumi.decodeString,
      ),
      targetResourceGroupId: pulumi.decodeInput(
        map['targetResourceGroupId'],
        pulumi.decodeString,
      ),
      targetVirtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['targetVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      targetVirtualMachineSize: pulumi.decodeOptionalInput(
        map['targetVirtualMachineSize'],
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
      unmanagedDisks: pulumi.decodeOptionalInput(
        map['unmanagedDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ReplicatedVMUnmanagedDisk.fromMap),
      ),
    );
  }
}
