// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference_response.dart';
import 'virtual_machine_scale_set_data_disk_response.dart';
import 'virtual_machine_scale_set_osdisk_response.dart';

/// Describes a virtual machine scale set storage profile.
class const VirtualMachineScaleSetStorageProfileResponse({
  /// Specifies the parameters that are used to add data disks to the virtual
  /// machines in the scale set. For more information about disks, see [About disks
  /// and VHDs for Azure virtual
  /// machines](https://learn.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<List<VirtualMachineScaleSetDataDiskResponse>?>? dataDisks,

  /// Specifies the disk controller type configured for the virtual machines in the scale set. Minimum api-version: 2022-08-01
  final pulumi.Input<String?>? diskControllerType,

  /// Specifies information about the image to use. You can specify information about
  /// platform images, marketplace images, or virtual machine images. This element is
  /// required when you want to use a platform image, marketplace image, or virtual
  /// machine image, but is not used in other creation operations.
  final pulumi.Input<ImageReferenceResponse?>? imageReference,

  /// Specifies information about the operating system disk used by the virtual
  /// machines in the scale set. For more information about disks, see [About disks
  /// and VHDs for Azure virtual
  /// machines](https://learn.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<VirtualMachineScaleSetOSDiskResponse?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetDataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetDataDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskControllerType': ?diskControllerType,
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ImageReferenceResponse,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetOSDiskResponse,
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
          VirtualMachineScaleSetDataDiskResponse.fromMap,
        ),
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
        VirtualMachineScaleSetOSDiskResponse.fromMap,
      ),
    );
  }
}
