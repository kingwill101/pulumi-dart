// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'protected_item_dynamic_memory_config.dart';
import 'vmware_to_az_stack_hcidisk_input.dart';
import 'vmware_to_az_stack_hcinic_input.dart';

/// VMware to AzStackHCI Protected item model custom properties.
class const VMwareToAzStackHCIProtectedItemModelCustomProperties({
  /// Gets or sets the location of Azure Arc HCI custom location resource.
  required final pulumi.Input<String> customLocationRegion,

  /// Gets or sets the list of disks to replicate.
  required final pulumi.Input<List<VMwareToAzStackHCIDiskInput>> disksToInclude,

  /// Protected item dynamic memory config.
  final pulumi.Input<ProtectedItemDynamicMemoryConfig?>? dynamicMemoryConfig,

  /// Gets or sets the ARM Id of the discovered machine.
  required final pulumi.Input<String> fabricDiscoveryMachineId,

  /// Gets or sets the hypervisor generation of the virtual machine possible values are 1,2.
  required final pulumi.Input<String> hyperVGeneration,

  /// Gets or sets the instance type.
  /// Expected value is 'VMwareToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets a value indicating whether memory is dynamical.
  final pulumi.Input<bool?>? isDynamicRam,

  /// Gets or sets the list of VM NIC to replicate.
  required final pulumi.Input<List<VMwareToAzStackHCINicInput>> nicsToInclude,

  /// Gets or sets a value indicating whether auto resync is to be done.
  final pulumi.Input<bool?>? performAutoResync,

  /// Gets or sets the run as account Id.
  required final pulumi.Input<String> runAsAccountId,

  /// Gets or sets the source DRA name.
  required final pulumi.Input<String> sourceDraName,

  /// Gets or sets the target storage container ARM Id.
  required final pulumi.Input<String> storageContainerId,

  /// Gets or sets the Target Arc Cluster Custom Location ARM Id.
  required final pulumi.Input<String> targetArcClusterCustomLocationId,

  /// Gets or sets the target CPU cores.
  final pulumi.Input<int?>? targetCpuCores,

  /// Gets or sets the target DRA name.
  required final pulumi.Input<String> targetDraName,

  /// Gets or sets the Target HCI Cluster ARM Id.
  required final pulumi.Input<String> targetHciClusterId,

  /// Gets or sets the target memory in mega-bytes.
  final pulumi.Input<int?>? targetMemoryInMegaBytes,

  /// Gets or sets the target network Id within AzStackHCI Cluster.
  final pulumi.Input<String?>? targetNetworkId,

  /// Gets or sets the target resource group ARM Id.
  required final pulumi.Input<String> targetResourceGroupId,

  /// Gets or sets the target VM display name.
  final pulumi.Input<String?>? targetVmName,

  /// Gets or sets the target test network Id within AzStackHCI Cluster.
  final pulumi.Input<String?>? testNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLocationRegion': customLocationRegion,
      'disksToInclude':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCIDiskInput>,
            List<Map<String, dynamic>>
          >(
            disksToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCIDiskInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dynamicMemoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProtectedItemDynamicMemoryConfig,
            Map<String, dynamic>
          >(dynamicMemoryConfig, (value) => value.toMap()),
      'fabricDiscoveryMachineId': fabricDiscoveryMachineId,
      'hyperVGeneration': hyperVGeneration,
      'instanceType': instanceType,
      'isDynamicRam': ?isDynamicRam,
      'nicsToInclude':
          pulumi.Input.mapInputValue<
            List<VMwareToAzStackHCINicInput>,
            List<Map<String, dynamic>>
          >(
            nicsToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareToAzStackHCINicInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performAutoResync': ?performAutoResync,
      'runAsAccountId': runAsAccountId,
      'sourceDraName': sourceDraName,
      'storageContainerId': storageContainerId,
      'targetArcClusterCustomLocationId': targetArcClusterCustomLocationId,
      'targetCpuCores': ?targetCpuCores,
      'targetDraName': targetDraName,
      'targetHciClusterId': targetHciClusterId,
      'targetMemoryInMegaBytes': ?targetMemoryInMegaBytes,
      'targetNetworkId': ?targetNetworkId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetVmName': ?targetVmName,
      'testNetworkId': ?testNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocationRegion: pulumi.decodeInput(
        map['customLocationRegion'],
        pulumi.decodeString,
      ),
      disksToInclude: pulumi.decodeInput(
        map['disksToInclude'],
        (value) =>
            pulumi.decodeObjectList(value, VMwareToAzStackHCIDiskInput.fromMap),
      ),
      dynamicMemoryConfig: pulumi.decodeOptionalObjectInput(
        map['dynamicMemoryConfig'],
        ProtectedItemDynamicMemoryConfig.fromMap,
      ),
      fabricDiscoveryMachineId: pulumi.decodeInput(
        map['fabricDiscoveryMachineId'],
        pulumi.decodeString,
      ),
      hyperVGeneration: pulumi.decodeInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      isDynamicRam: pulumi.decodeOptionalInput(
        map['isDynamicRam'],
        pulumi.decodeBool,
      ),
      nicsToInclude: pulumi.decodeInput(
        map['nicsToInclude'],
        (value) =>
            pulumi.decodeObjectList(value, VMwareToAzStackHCINicInput.fromMap),
      ),
      performAutoResync: pulumi.decodeOptionalInput(
        map['performAutoResync'],
        pulumi.decodeBool,
      ),
      runAsAccountId: pulumi.decodeInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      sourceDraName: pulumi.decodeInput(
        map['sourceDraName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      targetArcClusterCustomLocationId: pulumi.decodeInput(
        map['targetArcClusterCustomLocationId'],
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
