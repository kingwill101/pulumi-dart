// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_data_disk_response.dart';
import 'image_osdisk_response.dart';

/// Describes a storage profile.
class const ImageStorageProfileResponse({
  /// Specifies the parameters that are used to add a data disk to a virtual machine. &lt;br&gt;&lt;br&gt; For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<List<ImageDataDiskResponse>?>? dataDisks,

  /// Specifies information about the operating system disk used by the virtual machine. &lt;br&gt;&lt;br&gt; For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
  final pulumi.Input<ImageOSDiskResponse?>? osDisk,

  /// Specifies whether an image is zone resilient or not. Default is false. Zone resilient images can be created only in regions that provide Zone Redundant Storage (ZRS).
  final pulumi.Input<bool?>? zoneResilient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageDataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ImageDataDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ImageOSDiskResponse,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'zoneResilient': ?zoneResilient,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ImageDataDiskResponse.fromMap),
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        ImageOSDiskResponse.fromMap,
      ),
      zoneResilient: pulumi.decodeOptionalInput(
        map['zoneResilient'],
        pulumi.decodeBool,
      ),
    );
  }
}
