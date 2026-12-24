// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineStorageOsDisk({
  /// Specifies the caching requirements for the OS Disk. Possible values include `None`, `ReadOnly` and `ReadWrite`.
  final pulumi.Input<String?>? caching,

  /// Specifies how the OS Disk should be created. Possible values are `Attach` (managed disks only) and `FromImage`.
  required final pulumi.Input<String> createOption,

  /// Specifies the size of the OS Disk in gigabytes.
  final pulumi.Input<int?>? diskSizeGb,

  /// Specifies the Image URI in the format `publisherName:offer:skus:version`. This field can also specify the [VHD URI](https://docs.microsoft.com/azure/virtual-machines/linux/tutorial-custom-images) of a custom VM image to clone. When cloning a Custom (Unmanaged) Disk Image the `osType` field must be set.
  final pulumi.Input<String?>? imageUri,

  /// Specifies the ID of an existing Managed Disk which should be attached as the OS Disk of this Virtual Machine. If this is set then the `createOption` must be set to `Attach`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedDiskId,

  /// Specifies the type of Managed Disk which should be created. Possible values are `Standard_LRS`, `StandardSSD_LRS` or `Premium_LRS`.
  ///
  /// The following properties apply when using Unmanaged Disks:
  final pulumi.Input<String?>? managedDiskType,

  /// Specifies the name of the OS Disk.
  required final pulumi.Input<String> name,

  /// Specifies the Operating System on the OS Disk. Possible values are `Linux` and `Windows`.
  final pulumi.Input<String?>? osType,

  /// Specifies the URI of the VHD file backing this Unmanaged OS Disk. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vhdUri,

  /// Specifies if Write Accelerator is enabled on the disk. This can only be enabled on `Premium_LRS` managed disks with no caching and [M-Series VMs](https://docs.microsoft.com/azure/virtual-machines/workloads/sap/how-to-enable-write-accelerator). Defaults to `false`.
  ///
  /// The following properties apply when using Managed Disks:
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'createOption': createOption,
      'diskSizeGb': ?diskSizeGb,
      'imageUri': ?imageUri,
      'managedDiskId': ?managedDiskId,
      'managedDiskType': ?managedDiskType,
      'name': name,
      'osType': ?osType,
      'vhdUri': ?vhdUri,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      managedDiskId: pulumi.decodeOptionalInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      managedDiskType: pulumi.decodeOptionalInput(
        map['managedDiskType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      vhdUri: pulumi.decodeOptionalInput(map['vhdUri'], pulumi.decodeString),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
