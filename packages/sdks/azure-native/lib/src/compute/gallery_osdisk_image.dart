// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_disk_image_source.dart';
import 'host_caching.dart';

/// This is the OS disk image.
class const GalleryOSDiskImage({
  /// The host caching of the disk. Valid values are 'None', 'ReadOnly', and 'ReadWrite'
  final pulumi.Input<HostCaching?>? hostCaching,

  /// The source for the disk image.
  final pulumi.Input<GalleryDiskImageSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostCaching': ?pulumi.Input.mapOptionalInputValue<HostCaching, String>(
        hostCaching,
        (value) => value.wireValue,
      ),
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
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        GalleryDiskImageSource.fromMap,
      ),
    );
  }
}
