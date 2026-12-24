// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference.dart';
import 'virtual_machine_scale_set_data_disk.dart';
import 'virtual_machine_scale_set_osdisk.dart';

/// Describes a virtual machine scale set storage profile.
class const VirtualMachineScaleSetStorageProfile({
  /// Specifies the parameters that are used to add data disks to the virtual
  /// machines in the scale set. For more information about disks, see [About disks
  /// and VHDs for Azure virtual
  /// machines](https://learn.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<List<VirtualMachineScaleSetDataDisk>?>? dataDisks,

  /// Specifies the disk controller type configured for the virtual machines in the scale set. Minimum api-version: 2022-08-01
  final pulumi.Input<dynamic>? diskControllerType,

  /// Specifies information about the image to use. You can specify information about
  /// platform images, marketplace images, or virtual machine images. This element is
  /// required when you want to use a platform image, marketplace image, or virtual
  /// machine image, but is not used in other creation operations.
  final pulumi.Input<ImageReference?>? imageReference,

  /// Specifies information about the operating system disk used by the virtual
  /// machines in the scale set. For more information about disks, see [About disks
  /// and VHDs for Azure virtual
  /// machines](https://learn.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<VirtualMachineScaleSetOSDisk?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskControllerType': ?diskControllerType,
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ImageReference,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetOSDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineScaleSetDataDisk.fromMap,
        ),
      ),
      diskControllerType: pulumi.decodeOptionalInput(
        map['diskControllerType'],
        (value) => value,
      ),
      imageReference: pulumi.decodeOptionalObjectInput(
        map['imageReference'],
        ImageReference.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        VirtualMachineScaleSetOSDisk.fromMap,
      ),
    );
  }
}
