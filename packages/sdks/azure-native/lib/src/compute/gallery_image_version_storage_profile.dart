// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_artifact_version_full_source.dart';
import 'gallery_data_disk_image.dart';
import 'gallery_osdisk_image.dart';

/// This is the storage profile of a Gallery Image Version.
class const GalleryImageVersionStorageProfile({
  /// A list of data disk images.
  final pulumi.Input<List<GalleryDataDiskImage>?>? dataDiskImages,

  /// This is the OS disk image.
  final pulumi.Input<GalleryOSDiskImage?>? osDiskImage,

  /// The source of the gallery artifact version.
  final pulumi.Input<GalleryArtifactVersionFullSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDiskImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryDataDiskImage>,
            List<Map<String, dynamic>>
          >(
            dataDiskImages,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryDataDiskImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDiskImage':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryOSDiskImage,
            Map<String, dynamic>
          >(osDiskImage, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryArtifactVersionFullSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDiskImages: pulumi.decodeOptionalInput(
        map['dataDiskImages'],
        (value) => pulumi.decodeObjectList(value, GalleryDataDiskImage.fromMap),
      ),
      osDiskImage: pulumi.decodeOptionalObjectInput(
        map['osDiskImage'],
        GalleryOSDiskImage.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        GalleryArtifactVersionFullSource.fromMap,
      ),
    );
  }
}
