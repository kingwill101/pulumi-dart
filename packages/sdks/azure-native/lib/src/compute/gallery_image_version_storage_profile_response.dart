// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_artifact_version_full_source_response.dart';
import 'gallery_data_disk_image_response.dart';
import 'gallery_osdisk_image_response.dart';

/// This is the storage profile of a Gallery Image Version.
class const GalleryImageVersionStorageProfileResponse({
  /// A list of data disk images.
  final pulumi.Input<List<GalleryDataDiskImageResponse>?>? dataDiskImages,

  /// This is the OS disk image.
  final pulumi.Input<GalleryOSDiskImageResponse?>? osDiskImage,

  /// The source of the gallery artifact version.
  final pulumi.Input<GalleryArtifactVersionFullSourceResponse?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDiskImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryDataDiskImageResponse>,
            List<Map<String, dynamic>>
          >(
            dataDiskImages,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryDataDiskImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDiskImage':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryOSDiskImageResponse,
            Map<String, dynamic>
          >(osDiskImage, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryArtifactVersionFullSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDiskImages: pulumi.decodeOptionalInput(
        map['dataDiskImages'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryDataDiskImageResponse.fromMap,
        ),
      ),
      osDiskImage: pulumi.decodeOptionalObjectInput(
        map['osDiskImage'],
        GalleryOSDiskImageResponse.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        GalleryArtifactVersionFullSourceResponse.fromMap,
      ),
    );
  }
}
