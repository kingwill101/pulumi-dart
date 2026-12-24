// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_disk_response.dart';
import 'image_reference_response.dart';
import 'osdisk_response.dart';

/// Specifies the storage settings for the virtual machine disks.
class const StorageProfileResponse({
  /// Specifies whether the regional disks should be aligned/moved to the VM zone. This is applicable only for VMs with placement property set. Please note that this change is irreversible. Minimum api-version: 2024-11-01.
  final pulumi.Input<bool?>? alignRegionalDisksToVMZone,

  /// Specifies the parameters that are used to add a data disk to a virtual machine. For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<List<DataDiskResponse>?>? dataDisks,

  /// Specifies the disk controller type configured for the VM. **Note:** This property will be set to the default disk controller type if not specified provided virtual machine is being created with 'hyperVGeneration' set to V2 based on the capabilities of the operating system disk and VM size from the the specified minimum api version. You need to deallocate the VM before updating its disk controller type unless you are updating the VM size in the VM configuration which implicitly deallocates and reallocates the VM. Minimum api-version: 2022-08-01.
  final pulumi.Input<String?>? diskControllerType,

  /// Specifies information about the image to use. You can specify information about platform images, marketplace images, or virtual machine images. This element is required when you want to use a platform image, marketplace image, or virtual machine image, but is not used in other creation operations.
  final pulumi.Input<ImageReferenceResponse?>? imageReference,

  /// Specifies information about the operating system disk used by the virtual machine. For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<OSDiskResponse?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alignRegionalDisksToVMZone': ?alignRegionalDisksToVMZone,
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<DataDiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'diskControllerType': ?diskControllerType,
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ImageReferenceResponse,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            OSDiskResponse,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alignRegionalDisksToVMZone: pulumi.decodeOptionalInput(
        map['alignRegionalDisksToVMZone'],
        pulumi.decodeBool,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDiskResponse.fromMap),
      ),
      diskControllerType: pulumi.decodeOptionalInput(
        map['diskControllerType'],
        pulumi.decodeString,
      ),
      imageReference: pulumi.decodeOptionalObjectInput(
        map['imageReference'],
        ImageReferenceResponse.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        OSDiskResponse.fromMap,
      ),
    );
  }
}
