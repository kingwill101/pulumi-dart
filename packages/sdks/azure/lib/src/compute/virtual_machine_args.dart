// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_additional_capabilities.dart';
import 'virtual_machine_boot_diagnostics.dart';
import 'virtual_machine_identity.dart';
import 'virtual_machine_os_profile.dart';
import 'virtual_machine_os_profile_linux_config.dart';
import 'virtual_machine_os_profile_secret.dart';
import 'virtual_machine_os_profile_windows_config.dart';
import 'virtual_machine_plan.dart';
import 'virtual_machine_storage_data_disk.dart';
import 'virtual_machine_storage_image_reference.dart';
import 'virtual_machine_storage_os_disk.dart';

/// {@template pulumi_compute_virtual_machine_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// An `additionalCapabilities` block as defined below.
  final pulumi.Input<VirtualMachineAdditionalCapabilities?>?
  additionalCapabilities,

  /// The ID of the Availability Set in which the Virtual Machine should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? availabilitySetId,

  /// A `bootDiagnostics` block as defined below.
  final pulumi.Input<VirtualMachineBootDiagnostics?>? bootDiagnostics,

  /// Should the Data Disks (either the Managed Disks / VHD Blobs) be deleted when the Virtual Machine is destroyed? Defaults to `false`.
  ///
  /// &gt; **Note:** This setting works when instance is deleted via the provider only and don't forget to delete disks manually if you deleted VM manually. It can increase spending.
  final pulumi.Input<bool?>? deleteDataDisksOnTermination,

  /// Should the OS Disk (either the Managed Disk / VHD Blob) be deleted when the Virtual Machine is destroyed? Defaults to `false`.
  ///
  /// &gt; **Note:** This setting works when instance is deleted via the provider only and don't forget to delete disks manually if you deleted VM manually. It can increase spending.
  final pulumi.Input<bool?>? deleteOsDiskOnTermination,

  /// An `identity` block as defined below.
  final pulumi.Input<VirtualMachineIdentity?>? identity,

  /// Specifies the BYOL Type for this Virtual Machine. This is only applicable to Windows Virtual Machines. Possible values are `Windows_Client` and `Windows_Server`.
  final pulumi.Input<String?>? licenseType,

  /// Specifies the Azure Region where the Virtual Machine exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of Network Interface IDs which should be associated with the Virtual Machine.
  required final pulumi.Input<List<String>> networkInterfaceIds,

  /// An `osProfile` block as defined below. Required when `createOption` in the `storageOsDisk` block is set to `FromImage`.
  final pulumi.Input<VirtualMachineOsProfile?>? osProfile,

  /// (Required, when a Linux machine) An `osProfileLinuxConfig` block as defined below.
  final pulumi.Input<VirtualMachineOsProfileLinuxConfig?>? osProfileLinuxConfig,

  /// One or more `osProfileSecrets` blocks as defined below.
  final pulumi.Input<List<VirtualMachineOsProfileSecret>?>? osProfileSecrets,

  /// (Required, when a Windows machine) An `osProfileWindowsConfig` block as defined below.
  final pulumi.Input<VirtualMachineOsProfileWindowsConfig?>?
  osProfileWindowsConfig,

  /// A `plan` block as defined below.
  final pulumi.Input<VirtualMachinePlan?>? plan,

  /// The ID of the Network Interface (which must be attached to the Virtual Machine) which should be the Primary Network Interface for this Virtual Machine.
  final pulumi.Input<String?>? primaryNetworkInterfaceId,

  /// The ID of the Proximity Placement Group to which this Virtual Machine should be assigned. Changing this forces a new resource to be created
  final pulumi.Input<String?>? proximityPlacementGroupId,

  /// Specifies the name of the Resource Group in which the Virtual Machine should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// One or more `storageDataDisk` blocks as defined below.
  ///
  /// &gt; **Please Note:** Data Disks can also be attached either using this block or the `azure.compute.DataDiskAttachment` resource - but not both.
  final pulumi.Input<List<VirtualMachineStorageDataDisk>?>? storageDataDisks,

  /// A `storageImageReference` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<VirtualMachineStorageImageReference?>?
  storageImageReference,

  /// A `storageOsDisk` block as defined below.
  required final pulumi.Input<VirtualMachineStorageOsDisk> storageOsDisk,

  /// A mapping of tags to assign to the Virtual Machine.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the [size of the Virtual Machine](https://docs.microsoft.com/azure/virtual-machines/sizes-general). See also [Azure VM Naming Conventions](https://docs.microsoft.com/azure/virtual-machines/vm-naming-conventions).
  required final pulumi.Input<String> vmSize,

  /// A list of a single item of the Availability Zone which the Virtual Machine should be allocated in. Changing this forces a new resource to be created.
  ///
  /// &gt; **Please Note:** Availability Zones are [only supported in several regions at this time](https://docs.microsoft.com/azure/availability-zones/az-overview).
  ///
  /// For more information on the different example configurations, please check out the [Azure documentation](https://docs.microsoft.com/en-gb/rest/api/compute/virtualmachines/createorupdate#examples)
  final pulumi.Input<String?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'availabilitySetId': ?availabilitySetId,
      'bootDiagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineBootDiagnostics,
            Map<String, dynamic>
          >(bootDiagnostics, (value) => value.toMap()),
      'deleteDataDisksOnTermination': ?deleteDataDisksOnTermination,
      'deleteOsDiskOnTermination': ?deleteOsDiskOnTermination,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': ?location,
      'name': ?name,
      'networkInterfaceIds': networkInterfaceIds,
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineOsProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'osProfileLinuxConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineOsProfileLinuxConfig,
            Map<String, dynamic>
          >(osProfileLinuxConfig, (value) => value.toMap()),
      'osProfileSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineOsProfileSecret>,
            List<Map<String, dynamic>>
          >(
            osProfileSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineOsProfileSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osProfileWindowsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineOsProfileWindowsConfig,
            Map<String, dynamic>
          >(osProfileWindowsConfig, (value) => value.toMap()),
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'primaryNetworkInterfaceId': ?primaryNetworkInterfaceId,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'resourceGroupName': resourceGroupName,
      'storageDataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineStorageDataDisk>,
            List<Map<String, dynamic>>
          >(
            storageDataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineStorageDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageImageReference':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStorageImageReference,
            Map<String, dynamic>
          >(storageImageReference, (value) => value.toMap()),
      'storageOsDisk':
          pulumi.Input.mapInputValue<
            VirtualMachineStorageOsDisk,
            Map<String, dynamic>
          >(storageOsDisk, (value) => value.toMap()),
      'tags': ?tags,
      'vmSize': vmSize,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        VirtualMachineAdditionalCapabilities.fromMap,
      ),
      availabilitySetId: pulumi.decodeOptionalInput(
        map['availabilitySetId'],
        pulumi.decodeString,
      ),
      bootDiagnostics: pulumi.decodeOptionalObjectInput(
        map['bootDiagnostics'],
        VirtualMachineBootDiagnostics.fromMap,
      ),
      deleteDataDisksOnTermination: pulumi.decodeOptionalInput(
        map['deleteDataDisksOnTermination'],
        pulumi.decodeBool,
      ),
      deleteOsDiskOnTermination: pulumi.decodeOptionalInput(
        map['deleteOsDiskOnTermination'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        VirtualMachineIdentity.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaceIds: pulumi.decodeInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        VirtualMachineOsProfile.fromMap,
      ),
      osProfileLinuxConfig: pulumi.decodeOptionalObjectInput(
        map['osProfileLinuxConfig'],
        VirtualMachineOsProfileLinuxConfig.fromMap,
      ),
      osProfileSecrets: pulumi.decodeOptionalInput(
        map['osProfileSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineOsProfileSecret.fromMap,
        ),
      ),
      osProfileWindowsConfig: pulumi.decodeOptionalObjectInput(
        map['osProfileWindowsConfig'],
        VirtualMachineOsProfileWindowsConfig.fromMap,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        VirtualMachinePlan.fromMap,
      ),
      primaryNetworkInterfaceId: pulumi.decodeOptionalInput(
        map['primaryNetworkInterfaceId'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageDataDisks: pulumi.decodeOptionalInput(
        map['storageDataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineStorageDataDisk.fromMap,
        ),
      ),
      storageImageReference: pulumi.decodeOptionalObjectInput(
        map['storageImageReference'],
        VirtualMachineStorageImageReference.fromMap,
      ),
      storageOsDisk: pulumi.decodeObjectInput(
        map['storageOsDisk'],
        VirtualMachineStorageOsDisk.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(map['zones'], pulumi.decodeString),
    );
  }
}
