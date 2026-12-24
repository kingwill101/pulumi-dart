// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'protected_item_dynamic_memory_config_response.dart';
import 'vmware_to_az_stack_hcidisk_input_response.dart';
import 'vmware_to_az_stack_hcinic_input_response.dart';
import 'vmware_to_az_stack_hciprotected_disk_properties_response.dart';
import 'vmware_to_az_stack_hciprotected_nic_properties_response.dart';

/// VMware to AzStackHCI Protected item model custom properties.
class const VMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse({
  /// Gets or sets the location of the protected item.
  required final pulumi.Input<String> activeLocation,

  /// Gets or sets the location of Azure Arc HCI custom location resource.
  required final pulumi.Input<String> customLocationRegion,

  /// Gets or sets the list of disks to replicate.
  required final pulumi.Input<List<VMwareToAzStackHCIDiskInputResponse>>
  disksToInclude,

  /// Protected item dynamic memory config.
  final pulumi.Input<ProtectedItemDynamicMemoryConfigResponse?>?
  dynamicMemoryConfig,

  /// Gets or sets the ARM Id of the discovered machine.
  required final pulumi.Input<String> fabricDiscoveryMachineId,

  /// Gets or sets the recovery point Id to which the VM was failed over.
  required final pulumi.Input<String> failoverRecoveryPointId,

  /// Gets or sets the firmware type.
  required final pulumi.Input<String> firmwareType,

  /// Gets or sets the hypervisor generation of the virtual machine possible values are 1,2.
  required final pulumi.Input<String> hyperVGeneration,

  /// Gets or sets the initial replication progress percentage. This is calculated based on
  /// total bytes processed for all disks in the source VM.
  required final pulumi.Input<int> initialReplicationProgressPercentage,

  /// Gets or sets the instance type.
  /// Expected value is 'VMwareToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets a value indicating whether memory is dynamical.
  final pulumi.Input<bool?>? isDynamicRam,

  /// Gets or sets the last recovery point Id.
  required final pulumi.Input<String> lastRecoveryPointId,

  /// Gets or sets the last recovery point received time.
  required final pulumi.Input<String> lastRecoveryPointReceived,

  /// Gets or sets the latest timestamp that replication status is updated.
  required final pulumi.Input<String> lastReplicationUpdateTime,

  /// Gets or sets the migration progress percentage.
  required final pulumi.Input<int> migrationProgressPercentage,

  /// Gets or sets the list of VM NIC to replicate.
  required final pulumi.Input<List<VMwareToAzStackHCINicInputResponse>>
  nicsToInclude,

  /// Gets or sets the name of the OS.
  required final pulumi.Input<String> osName,

  /// Gets or sets the type of the OS.
  required final pulumi.Input<String> osType,

  /// Gets or sets a value indicating whether auto resync is to be done.
  final pulumi.Input<bool?>? performAutoResync,

  /// Gets or sets the list of protected disks.
  required final pulumi.Input<
    List<VMwareToAzStackHCIProtectedDiskPropertiesResponse>
  >
  protectedDisks,

  /// Gets or sets the VM NIC details.
  required final pulumi.Input<
    List<VMwareToAzStackHCIProtectedNicPropertiesResponse>
  >
  protectedNics,

  /// Gets or sets the resume progress percentage.
  required final pulumi.Input<int> resumeProgressPercentage,

  /// Gets or sets the resume retry count.
  required final pulumi.Input<double> resumeRetryCount,

  /// Gets or sets the resync progress percentage. This is calculated based on total bytes
  /// processed for all disks in the source VM.
  required final pulumi.Input<int> resyncProgressPercentage,

  /// Gets or sets a value indicating whether resync is required.
  required final pulumi.Input<bool> resyncRequired,

  /// Gets or sets the resync retry count.
  required final pulumi.Input<double> resyncRetryCount,

  /// Gets or sets the resync state.
  required final pulumi.Input<String> resyncState,

  /// Gets or sets the run as account Id.
  required final pulumi.Input<String> runAsAccountId,

  /// Gets or sets the source appliance name.
  required final pulumi.Input<String> sourceApplianceName,

  /// Gets or sets the source VM CPU cores.
  required final pulumi.Input<int> sourceCpuCores,

  /// Gets or sets the source DRA name.
  required final pulumi.Input<String> sourceDraName,

  /// Gets or sets the source VM ram memory size in megabytes.
  required final pulumi.Input<double> sourceMemoryInMegaBytes,

  /// Gets or sets the source VM display name.
  required final pulumi.Input<String> sourceVmName,

  /// Gets or sets the target storage container ARM Id.
  required final pulumi.Input<String> storageContainerId,

  /// Gets or sets the target appliance name.
  required final pulumi.Input<String> targetApplianceName,

  /// Gets or sets the Target Arc Cluster Custom Location ARM Id.
  required final pulumi.Input<String> targetArcClusterCustomLocationId,

  /// Gets or sets the Target AzStackHCI cluster name.
  required final pulumi.Input<String> targetAzStackHciClusterName,

  /// Gets or sets the target CPU cores.
  final pulumi.Input<int?>? targetCpuCores,

  /// Gets or sets the target DRA name.
  required final pulumi.Input<String> targetDraName,

  /// Gets or sets the Target HCI Cluster ARM Id.
  required final pulumi.Input<String> targetHciClusterId,

  /// Gets or sets the target location.
  required final pulumi.Input<String> targetLocation,

  /// Gets or sets the target memory in mega-bytes.
  final pulumi.Input<int?>? targetMemoryInMegaBytes,

  /// Gets or sets the target network Id within AzStackHCI Cluster.
  final pulumi.Input<String?>? targetNetworkId,

  /// Gets or sets the target resource group ARM Id.
  required final pulumi.Input<String> targetResourceGroupId,

  /// Gets or sets the BIOS Id of the target AzStackHCI VM.
  required final pulumi.Input<String> targetVmBiosId,

  /// Gets or sets the target VM display name.
  final pulumi.Input<String?>? targetVmName,

  /// Gets or sets the target test network Id within AzStackHCI Cluster.
  final pulumi.Input<String?>? testNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocation': activeLocation,
      'customLocationRegion': customLocationRegion,
      'disksToInclude':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCIDiskInputResponse>,
            List<Map<String, dynamic>>
          >(
            disksToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCIDiskInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dynamicMemoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProtectedItemDynamicMemoryConfigResponse,
            Map<String, dynamic>
          >(dynamicMemoryConfig, (value) => value.toMap()),
      'fabricDiscoveryMachineId': fabricDiscoveryMachineId,
      'failoverRecoveryPointId': failoverRecoveryPointId,
      'firmwareType': firmwareType,
      'hyperVGeneration': hyperVGeneration,
      'initialReplicationProgressPercentage':
          initialReplicationProgressPercentage,
      'instanceType': instanceType,
      'isDynamicRam': ?isDynamicRam,
      'lastRecoveryPointId': lastRecoveryPointId,
      'lastRecoveryPointReceived': lastRecoveryPointReceived,
      'lastReplicationUpdateTime': lastReplicationUpdateTime,
      'migrationProgressPercentage': migrationProgressPercentage,
      'nicsToInclude':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCINicInputResponse>,
            List<Map<String, dynamic>>
          >(
            nicsToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCINicInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osName': osName,
      'osType': osType,
      'performAutoResync': ?performAutoResync,
      'protectedDisks':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCIProtectedDiskPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCIProtectedDiskPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedNics':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCIProtectedNicPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            protectedNics,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCIProtectedNicPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resumeProgressPercentage': resumeProgressPercentage,
      'resumeRetryCount': resumeRetryCount,
      'resyncProgressPercentage': resyncProgressPercentage,
      'resyncRequired': resyncRequired,
      'resyncRetryCount': resyncRetryCount,
      'resyncState': resyncState,
      'runAsAccountId': runAsAccountId,
      'sourceApplianceName': sourceApplianceName,
      'sourceCpuCores': sourceCpuCores,
      'sourceDraName': sourceDraName,
      'sourceMemoryInMegaBytes': sourceMemoryInMegaBytes,
      'sourceVmName': sourceVmName,
      'storageContainerId': storageContainerId,
      'targetApplianceName': targetApplianceName,
      'targetArcClusterCustomLocationId': targetArcClusterCustomLocationId,
      'targetAzStackHciClusterName': targetAzStackHciClusterName,
      'targetCpuCores': ?targetCpuCores,
      'targetDraName': targetDraName,
      'targetHciClusterId': targetHciClusterId,
      'targetLocation': targetLocation,
      'targetMemoryInMegaBytes': ?targetMemoryInMegaBytes,
      'targetNetworkId': ?targetNetworkId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetVmBiosId': targetVmBiosId,
      'targetVmName': ?targetVmName,
      'testNetworkId': ?testNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeLocation: pulumi.decodeInput(
        map['activeLocation'],
        pulumi.decodeString,
      ),
      customLocationRegion: pulumi.decodeInput(
        map['customLocationRegion'],
        pulumi.decodeString,
      ),
      disksToInclude: pulumi.decodeInput(
        map['disksToInclude'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareToAzStackHCIDiskInputResponse.fromMap,
        ),
      ),
      dynamicMemoryConfig: pulumi.decodeOptionalObjectInput(
        map['dynamicMemoryConfig'],
        ProtectedItemDynamicMemoryConfigResponse.fromMap,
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
      hyperVGeneration: pulumi.decodeInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      initialReplicationProgressPercentage: pulumi.decodeInput(
        map['initialReplicationProgressPercentage'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      isDynamicRam: pulumi.decodeOptionalInput(
        map['isDynamicRam'],
        pulumi.decodeBool,
      ),
      lastRecoveryPointId: pulumi.decodeInput(
        map['lastRecoveryPointId'],
        pulumi.decodeString,
      ),
      lastRecoveryPointReceived: pulumi.decodeInput(
        map['lastRecoveryPointReceived'],
        pulumi.decodeString,
      ),
      lastReplicationUpdateTime: pulumi.decodeInput(
        map['lastReplicationUpdateTime'],
        pulumi.decodeString,
      ),
      migrationProgressPercentage: pulumi.decodeInput(
        map['migrationProgressPercentage'],
        pulumi.decodeInt,
      ),
      nicsToInclude: pulumi.decodeInput(
        map['nicsToInclude'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareToAzStackHCINicInputResponse.fromMap,
        ),
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      performAutoResync: pulumi.decodeOptionalInput(
        map['performAutoResync'],
        pulumi.decodeBool,
      ),
      protectedDisks: pulumi.decodeInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareToAzStackHCIProtectedDiskPropertiesResponse.fromMap,
        ),
      ),
      protectedNics: pulumi.decodeInput(
        map['protectedNics'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareToAzStackHCIProtectedNicPropertiesResponse.fromMap,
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
        pulumi.decodeBool,
      ),
      resyncRetryCount: pulumi.decodeInput(
        map['resyncRetryCount'],
        pulumi.decodeNumber,
      ),
      resyncState: pulumi.decodeInput(map['resyncState'], pulumi.decodeString),
      runAsAccountId: pulumi.decodeInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      sourceApplianceName: pulumi.decodeInput(
        map['sourceApplianceName'],
        pulumi.decodeString,
      ),
      sourceCpuCores: pulumi.decodeInput(
        map['sourceCpuCores'],
        pulumi.decodeInt,
      ),
      sourceDraName: pulumi.decodeInput(
        map['sourceDraName'],
        pulumi.decodeString,
      ),
      sourceMemoryInMegaBytes: pulumi.decodeInput(
        map['sourceMemoryInMegaBytes'],
        pulumi.decodeNumber,
      ),
      sourceVmName: pulumi.decodeInput(
        map['sourceVmName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      targetApplianceName: pulumi.decodeInput(
        map['targetApplianceName'],
        pulumi.decodeString,
      ),
      targetArcClusterCustomLocationId: pulumi.decodeInput(
        map['targetArcClusterCustomLocationId'],
        pulumi.decodeString,
      ),
      targetAzStackHciClusterName: pulumi.decodeInput(
        map['targetAzStackHciClusterName'],
        pulumi.decodeString,
      ),
      targetCpuCores: pulumi.decodeOptionalInput(
        map['targetCpuCores'],
        pulumi.decodeInt,
      ),
      targetDraName: pulumi.decodeInput(
        map['targetDraName'],
        pulumi.decodeString,
      ),
      targetHciClusterId: pulumi.decodeInput(
        map['targetHciClusterId'],
        pulumi.decodeString,
      ),
      targetLocation: pulumi.decodeInput(
        map['targetLocation'],
        pulumi.decodeString,
      ),
      targetMemoryInMegaBytes: pulumi.decodeOptionalInput(
        map['targetMemoryInMegaBytes'],
        pulumi.decodeInt,
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetResourceGroupId: pulumi.decodeInput(
        map['targetResourceGroupId'],
        pulumi.decodeString,
      ),
      targetVmBiosId: pulumi.decodeInput(
        map['targetVmBiosId'],
        pulumi.decodeString,
      ),
      targetVmName: pulumi.decodeOptionalInput(
        map['targetVmName'],
        pulumi.decodeString,
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
