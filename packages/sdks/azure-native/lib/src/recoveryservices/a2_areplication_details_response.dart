// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_aprotected_disk_details_response.dart';
import 'a2_aprotected_managed_disk_details_response.dart';
import 'a2_aunprotected_disk_details_response.dart';
import 'azure_to_azure_vm_synced_config_details_response.dart';
import 'extended_location_response.dart';
import 'vmnic_details_response.dart';

/// A2A provider specific settings.
class const A2AReplicationDetailsResponse({
  /// Agent certificate expiry date.
  required final pulumi.Input<String> agentCertificateExpiryDate,

  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// The agent version.
  final pulumi.Input<String?>? agentVersion,

  /// A value indicating whether the auto protection is enabled.
  final pulumi.Input<String?>? autoProtectionOfDataDisk,

  /// A value indicating the churn option selected by user.
  required final pulumi.Input<String> churnOptionSelected,

  /// The fabric specific object Id of the virtual machine.
  final pulumi.Input<String?>? fabricObjectId,

  /// The initial primary extended location.
  final pulumi.Input<ExtendedLocationResponse?>? initialPrimaryExtendedLocation,

  /// The initial primary fabric location.
  required final pulumi.Input<String> initialPrimaryFabricLocation,

  /// The initial primary availability zone.
  required final pulumi.Input<String> initialPrimaryZone,

  /// The initial recovery extended location.
  final pulumi.Input<ExtendedLocationResponse?>?
  initialRecoveryExtendedLocation,

  /// The initial recovery fabric location.
  required final pulumi.Input<String> initialRecoveryFabricLocation,

  /// The initial recovery availability zone.
  required final pulumi.Input<String> initialRecoveryZone,

  /// Gets the Instance type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// A value indicating if the cluster infra is ready or not.
  final pulumi.Input<bool?>? isClusterInfraReady,

  /// A value indicating whether agent certificate update is required.
  final pulumi.Input<bool?>? isReplicationAgentCertificateUpdateRequired,

  /// A value indicating whether replication agent update is required.
  final pulumi.Input<bool?>? isReplicationAgentUpdateRequired,

  /// The last heartbeat received from the source server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The time (in UTC) when the last RPO value was calculated by Protection Service.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// An id associated with the PE that survives actions like switch protection which change the backing PE/CPE objects internally.The lifecycle id gets carried forward to have a link/continuity in being able to have an Id that denotes the "same" protected item even though other internal Ids/ARM Id might be changing.
  final pulumi.Input<String?>? lifecycleId,

  /// The management Id.
  final pulumi.Input<String?>? managementId,

  /// The type of the monitoring job. The progress is contained in MonitoringPercentageCompletion property.
  final pulumi.Input<String?>? monitoringJobType,

  /// The percentage of the monitoring job. The type of the monitoring job is defined by MonitoringJobType property.
  final pulumi.Input<int?>? monitoringPercentageCompletion,

  /// Whether Multi VM group is auto created or specified by user.
  final pulumi.Input<String?>? multiVmGroupCreateOption,

  /// The multi vm group Id.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi vm group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The type of operating system.
  final pulumi.Input<String?>? osType,

  /// The primary availability zone.
  final pulumi.Input<String?>? primaryAvailabilityZone,

  /// The primary Extended Location.
  final pulumi.Input<ExtendedLocationResponse?>? primaryExtendedLocation,

  /// Primary fabric location.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// The list of protected disks.
  final pulumi.Input<List<A2AProtectedDiskDetailsResponse>?>? protectedDisks,

  /// The list of protected managed disks.
  final pulumi.Input<List<A2AProtectedManagedDiskDetailsResponse>?>?
  protectedManagedDisks,

  /// The replication protection cluster Id.
  final pulumi.Input<String?>? protectionClusterId,

  /// The recovery availability set.
  final pulumi.Input<String?>? recoveryAvailabilitySet,

  /// The recovery availability zone.
  final pulumi.Input<String?>? recoveryAvailabilityZone,

  /// The recovery azure generation.
  required final pulumi.Input<String> recoveryAzureGeneration,

  /// The recovery resource group.
  final pulumi.Input<String?>? recoveryAzureResourceGroupId,

  /// The name of recovery virtual machine.
  final pulumi.Input<String?>? recoveryAzureVMName,

  /// The size of recovery virtual machine.
  final pulumi.Input<String?>? recoveryAzureVMSize,

  /// The recovery boot diagnostic storage account Arm Id.
  final pulumi.Input<String?>? recoveryBootDiagStorageAccountId,

  /// The recovery capacity reservation group Id.
  final pulumi.Input<String?>? recoveryCapacityReservationGroupId,

  /// The recovery cloud service.
  final pulumi.Input<String?>? recoveryCloudService,

  /// The recovery Extended Location.
  final pulumi.Input<ExtendedLocationResponse?>? recoveryExtendedLocation,

  /// The recovery fabric location.
  final pulumi.Input<String?>? recoveryFabricLocation,

  /// The recovery fabric object Id.
  final pulumi.Input<String?>? recoveryFabricObjectId,

  /// The recovery proximity placement group Id.
  final pulumi.Input<String?>? recoveryProximityPlacementGroupId,

  /// The recovery virtual machine scale set id.
  final pulumi.Input<String?>? recoveryVirtualMachineScaleSetId,

  /// The last RPO value in seconds.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The recovery virtual network.
  final pulumi.Input<String?>? selectedRecoveryAzureNetworkId,

  /// The test failover virtual network.
  final pulumi.Input<String?>? selectedTfoAzureNetworkId,

  /// The test failover fabric object Id.
  final pulumi.Input<String?>? testFailoverRecoveryFabricObjectId,

  /// The test failover vm name.
  final pulumi.Input<String?>? tfoAzureVMName,

  /// The list of unprotected disks.
  final pulumi.Input<List<A2AUnprotectedDiskDetailsResponse>?>?
  unprotectedDisks,

  /// The encryption type of the VM.
  required final pulumi.Input<String> vmEncryptionType,

  /// The virtual machine nic details.
  final pulumi.Input<List<VMNicDetailsResponse>?>? vmNics,

  /// The protection state for the vm.
  final pulumi.Input<String?>? vmProtectionState,

  /// The protection state description for the vm.
  final pulumi.Input<String?>? vmProtectionStateDescription,

  /// The synced configuration details.
  final pulumi.Input<AzureToAzureVmSyncedConfigDetailsResponse?>?
  vmSyncedConfigDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCertificateExpiryDate': agentCertificateExpiryDate,
      'agentExpiryDate': ?agentExpiryDate,
      'agentVersion': ?agentVersion,
      'autoProtectionOfDataDisk': ?autoProtectionOfDataDisk,
      'churnOptionSelected': churnOptionSelected,
      'fabricObjectId': ?fabricObjectId,
      'initialPrimaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialPrimaryExtendedLocation, (value) => value.toMap()),
      'initialPrimaryFabricLocation': initialPrimaryFabricLocation,
      'initialPrimaryZone': initialPrimaryZone,
      'initialRecoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialRecoveryExtendedLocation, (value) => value.toMap()),
      'initialRecoveryFabricLocation': initialRecoveryFabricLocation,
      'initialRecoveryZone': initialRecoveryZone,
      'instanceType': instanceType,
      'isClusterInfraReady': ?isClusterInfraReady,
      'isReplicationAgentCertificateUpdateRequired':
          ?isReplicationAgentCertificateUpdateRequired,
      'isReplicationAgentUpdateRequired': ?isReplicationAgentUpdateRequired,
      'lastHeartbeat': ?lastHeartbeat,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'lifecycleId': ?lifecycleId,
      'managementId': ?managementId,
      'monitoringJobType': ?monitoringJobType,
      'monitoringPercentageCompletion': ?monitoringPercentageCompletion,
      'multiVmGroupCreateOption': ?multiVmGroupCreateOption,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'osType': ?osType,
      'primaryAvailabilityZone': ?primaryAvailabilityZone,
      'primaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(primaryExtendedLocation, (value) => value.toMap()),
      'primaryFabricLocation': ?primaryFabricLocation,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AProtectedManagedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AProtectedManagedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectionClusterId': ?protectionClusterId,
      'recoveryAvailabilitySet': ?recoveryAvailabilitySet,
      'recoveryAvailabilityZone': ?recoveryAvailabilityZone,
      'recoveryAzureGeneration': recoveryAzureGeneration,
      'recoveryAzureResourceGroupId': ?recoveryAzureResourceGroupId,
      'recoveryAzureVMName': ?recoveryAzureVMName,
      'recoveryAzureVMSize': ?recoveryAzureVMSize,
      'recoveryBootDiagStorageAccountId': ?recoveryBootDiagStorageAccountId,
      'recoveryCapacityReservationGroupId': ?recoveryCapacityReservationGroupId,
      'recoveryCloudService': ?recoveryCloudService,
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
      'recoveryFabricLocation': ?recoveryFabricLocation,
      'recoveryFabricObjectId': ?recoveryFabricObjectId,
      'recoveryProximityPlacementGroupId': ?recoveryProximityPlacementGroupId,
      'recoveryVirtualMachineScaleSetId': ?recoveryVirtualMachineScaleSetId,
      'rpoInSeconds': ?rpoInSeconds,
      'selectedRecoveryAzureNetworkId': ?selectedRecoveryAzureNetworkId,
      'selectedTfoAzureNetworkId': ?selectedTfoAzureNetworkId,
      'testFailoverRecoveryFabricObjectId': ?testFailoverRecoveryFabricObjectId,
      'tfoAzureVMName': ?tfoAzureVMName,
      'unprotectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AUnprotectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            unprotectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AUnprotectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmEncryptionType': vmEncryptionType,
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
      'vmSyncedConfigDetails':
          ?pulumi.Input.mapOptionalInputValue<
            AzureToAzureVmSyncedConfigDetailsResponse,
            Map<String, dynamic>
          >(vmSyncedConfigDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCertificateExpiryDate: pulumi.decodeInput(
        map['agentCertificateExpiryDate'],
        pulumi.decodeString,
      ),
      agentExpiryDate: pulumi.decodeOptionalInput(
        map['agentExpiryDate'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      autoProtectionOfDataDisk: pulumi.decodeOptionalInput(
        map['autoProtectionOfDataDisk'],
        pulumi.decodeString,
      ),
      churnOptionSelected: pulumi.decodeInput(
        map['churnOptionSelected'],
        pulumi.decodeString,
      ),
      fabricObjectId: pulumi.decodeOptionalInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      initialPrimaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialPrimaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialPrimaryFabricLocation: pulumi.decodeInput(
        map['initialPrimaryFabricLocation'],
        pulumi.decodeString,
      ),
      initialPrimaryZone: pulumi.decodeInput(
        map['initialPrimaryZone'],
        pulumi.decodeString,
      ),
      initialRecoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialRecoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialRecoveryFabricLocation: pulumi.decodeInput(
        map['initialRecoveryFabricLocation'],
        pulumi.decodeString,
      ),
      initialRecoveryZone: pulumi.decodeInput(
        map['initialRecoveryZone'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      isClusterInfraReady: pulumi.decodeOptionalInput(
        map['isClusterInfraReady'],
        pulumi.decodeBool,
      ),
      isReplicationAgentCertificateUpdateRequired: pulumi.decodeOptionalInput(
        map['isReplicationAgentCertificateUpdateRequired'],
        pulumi.decodeBool,
      ),
      isReplicationAgentUpdateRequired: pulumi.decodeOptionalInput(
        map['isReplicationAgentUpdateRequired'],
        pulumi.decodeBool,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      lifecycleId: pulumi.decodeOptionalInput(
        map['lifecycleId'],
        pulumi.decodeString,
      ),
      managementId: pulumi.decodeOptionalInput(
        map['managementId'],
        pulumi.decodeString,
      ),
      monitoringJobType: pulumi.decodeOptionalInput(
        map['monitoringJobType'],
        pulumi.decodeString,
      ),
      monitoringPercentageCompletion: pulumi.decodeOptionalInput(
        map['monitoringPercentageCompletion'],
        pulumi.decodeInt,
      ),
      multiVmGroupCreateOption: pulumi.decodeOptionalInput(
        map['multiVmGroupCreateOption'],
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
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      primaryAvailabilityZone: pulumi.decodeOptionalInput(
        map['primaryAvailabilityZone'],
        pulumi.decodeString,
      ),
      primaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['primaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      protectedManagedDisks: pulumi.decodeOptionalInput(
        map['protectedManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AProtectedManagedDiskDetailsResponse.fromMap,
        ),
      ),
      protectionClusterId: pulumi.decodeOptionalInput(
        map['protectionClusterId'],
        pulumi.decodeString,
      ),
      recoveryAvailabilitySet: pulumi.decodeOptionalInput(
        map['recoveryAvailabilitySet'],
        pulumi.decodeString,
      ),
      recoveryAvailabilityZone: pulumi.decodeOptionalInput(
        map['recoveryAvailabilityZone'],
        pulumi.decodeString,
      ),
      recoveryAzureGeneration: pulumi.decodeInput(
        map['recoveryAzureGeneration'],
        pulumi.decodeString,
      ),
      recoveryAzureResourceGroupId: pulumi.decodeOptionalInput(
        map['recoveryAzureResourceGroupId'],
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
      recoveryBootDiagStorageAccountId: pulumi.decodeOptionalInput(
        map['recoveryBootDiagStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryCapacityReservationGroupId: pulumi.decodeOptionalInput(
        map['recoveryCapacityReservationGroupId'],
        pulumi.decodeString,
      ),
      recoveryCloudService: pulumi.decodeOptionalInput(
        map['recoveryCloudService'],
        pulumi.decodeString,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      recoveryFabricLocation: pulumi.decodeOptionalInput(
        map['recoveryFabricLocation'],
        pulumi.decodeString,
      ),
      recoveryFabricObjectId: pulumi.decodeOptionalInput(
        map['recoveryFabricObjectId'],
        pulumi.decodeString,
      ),
      recoveryProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['recoveryProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      recoveryVirtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['recoveryVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
      selectedRecoveryAzureNetworkId: pulumi.decodeOptionalInput(
        map['selectedRecoveryAzureNetworkId'],
        pulumi.decodeString,
      ),
      selectedTfoAzureNetworkId: pulumi.decodeOptionalInput(
        map['selectedTfoAzureNetworkId'],
        pulumi.decodeString,
      ),
      testFailoverRecoveryFabricObjectId: pulumi.decodeOptionalInput(
        map['testFailoverRecoveryFabricObjectId'],
        pulumi.decodeString,
      ),
      tfoAzureVMName: pulumi.decodeOptionalInput(
        map['tfoAzureVMName'],
        pulumi.decodeString,
      ),
      unprotectedDisks: pulumi.decodeOptionalInput(
        map['unprotectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AUnprotectedDiskDetailsResponse.fromMap,
        ),
      ),
      vmEncryptionType: pulumi.decodeInput(
        map['vmEncryptionType'],
        pulumi.decodeString,
      ),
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
      vmSyncedConfigDetails: pulumi.decodeOptionalObjectInput(
        map['vmSyncedConfigDetails'],
        AzureToAzureVmSyncedConfigDetailsResponse.fromMap,
      ),
    );
  }
}
