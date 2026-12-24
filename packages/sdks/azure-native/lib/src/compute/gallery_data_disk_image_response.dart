// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_disk_image_source_response.dart';

/// This is the data disk image.
class const GalleryDataDiskImageResponse({
  /// The host caching of the disk. Valid values are 'None', 'ReadOnly', and 'ReadWrite'
  final pulumi.Input<String?>? hostCaching,

  /// This property specifies the logical unit number of the data disk. This value is used to identify data disks within the Virtual Machine and therefore must be unique for each data disk attached to the Virtual Machine.
  required final pulumi.Input<int> lun,

  /// This property indicates the size of the VHD to be created.
  required final pulumi.Input<int> sizeInGB,

  /// The source for the disk image.
  final pulumi.Input<GalleryDiskImageSourceResponse?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostCaching': ?hostCaching,
      'lun': lun,
      'sizeInGB': sizeInGB,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryDiskImageSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostCaching: pulumi.decodeOptionalInput(
        map['hostCaching'],
        pulumi.decodeString,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      sizeInGB: pulumi.decodeInput(map['sizeInGB'], pulumi.decodeInt),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        GalleryDiskImageSourceResponse.fromMap,
      ),
    );
  }
}
