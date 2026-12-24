// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_disk_image_source.dart';
import 'host_caching.dart';

/// This is the data disk image.
class const GalleryDataDiskImage({
  /// The host caching of the disk. Valid values are 'None', 'ReadOnly', and 'ReadWrite'
  final pulumi.Input<HostCaching?>? hostCaching,

  /// This property specifies the logical unit number of the data disk. This value is used to identify data disks within the Virtual Machine and therefore must be unique for each data disk attached to the Virtual Machine.
  required final pulumi.Input<int> lun,

  /// The source for the disk image.
  final pulumi.Input<GalleryDiskImageSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostCaching': ?pulumi.Input.mapOptionalInputValue<HostCaching, String>(
        hostCaching,
        (value) => value.wireValue,
      ),
      'lun': lun,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryDiskImageSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostCaching: pulumi.decodeEnumOptionalInput(
        map['hostCaching'],
        HostCaching.fromValue,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        GalleryDiskImageSource.fromMap,
      ),
    );
  }
}
