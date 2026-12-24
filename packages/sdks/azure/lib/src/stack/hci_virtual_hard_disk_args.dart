// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_stack_hci_virtual_hard_disk_hci_virtual_hard_disk_args_doc}
/// The set of arguments for HciVirtualHardDisk.
/// {@endtemplate}
/// {@macro pulumi_stack_hci_virtual_hard_disk_hci_virtual_hard_disk_args_doc}
class const HciVirtualHardDiskArgs({
  /// The block size of the disk in bytes. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<int?>? blockSizeInBytes,

  /// The ID of the Custom Location where the Azure Stack HCI Virtual Hard Disk should exist. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  required final pulumi.Input<String> customLocationId,

  /// The format of the disk file. Possible values are `vhdx` and `vhd`. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<String?>? diskFileFormat,

  /// The size of the disk in GB. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  required final pulumi.Input<int> diskSizeInGb,

  /// Whether to enable dynamic sizing for the Azure Stack HCI Virtual Hard Disk. Defaults to `false`. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<bool?>? dynamicEnabled,

  /// The hypervisor generation of the Azure Stack HCI Virtual Hard Disk. Possible values are `V1` and `V2`. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<String?>? hypervGeneration,

  /// The Azure Region where the Azure Stack HCI Virtual Hard Disk should exist. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<String?>? location,

  /// The logical sector size of the disk in bytes. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<int?>? logicalSectorInBytes,

  /// The name which should be used for this Azure Stack HCI Virtual Hard Disk. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<String?>? name,

  /// The physical sector size of the disk in bytes. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<int?>? physicalSectorInBytes,

  /// The name of the Resource Group where the Azure Stack HCI Virtual Hard Disk should exist. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Azure Stack HCI Storage Path used for this Virtual Hard Disk. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  ///
  /// &gt; **Note:** If `storagePathId` is not specified, the Virtual Hard Disk will be placed in a high availability Storage Path. If you experience a diff you may need to add this to `ignoreChanges`.
  final pulumi.Input<String?>? storagePathId,

  /// A mapping of tags which should be assigned to the Azure Stack HCI Virtual Hard Disk.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockSizeInBytes': ?blockSizeInBytes,
      'customLocationId': customLocationId,
      'diskFileFormat': ?diskFileFormat,
      'diskSizeInGb': diskSizeInGb,
      'dynamicEnabled': ?dynamicEnabled,
      'hypervGeneration': ?hypervGeneration,
      'location': ?location,
      'logicalSectorInBytes': ?logicalSectorInBytes,
      'name': ?name,
      'physicalSectorInBytes': ?physicalSectorInBytes,
      'resourceGroupName': resourceGroupName,
      'storagePathId': ?storagePathId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockSizeInBytes: pulumi.decodeOptionalInput(
        map['blockSizeInBytes'],
        pulumi.decodeInt,
      ),
      customLocationId: pulumi.decodeInput(
        map['customLocationId'],
        pulumi.decodeString,
      ),
      diskFileFormat: pulumi.decodeOptionalInput(
        map['diskFileFormat'],
        pulumi.decodeString,
      ),
      diskSizeInGb: pulumi.decodeInput(map['diskSizeInGb'], pulumi.decodeInt),
      dynamicEnabled: pulumi.decodeOptionalInput(
        map['dynamicEnabled'],
        pulumi.decodeBool,
      ),
      hypervGeneration: pulumi.decodeOptionalInput(
        map['hypervGeneration'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicalSectorInBytes: pulumi.decodeOptionalInput(
        map['logicalSectorInBytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      physicalSectorInBytes: pulumi.decodeOptionalInput(
        map['physicalSectorInBytes'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storagePathId: pulumi.decodeOptionalInput(
        map['storagePathId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
