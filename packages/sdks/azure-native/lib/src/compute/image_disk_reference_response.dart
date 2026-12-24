// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source image used for creating the disk.
class const ImageDiskReferenceResponse({
  /// A relative uri containing a community Azure Compute Gallery image reference.
  final pulumi.Input<String?>? communityGalleryImageId,

  /// A relative uri containing either a Platform Image Repository, user image, or Azure Compute Gallery image reference.
  final pulumi.Input<String?>? id,

  /// If the disk is created from an image's data disk, this is an index that indicates which of the data disks in the image to use. For OS disks, this field is null.
  final pulumi.Input<int?>? lun,

  /// A relative uri containing a direct shared Azure Compute Gallery image reference.
  final pulumi.Input<String?>? sharedGalleryImageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryImageId': ?communityGalleryImageId,
      'id': ?id,
      'lun': ?lun,
      'sharedGalleryImageId': ?sharedGalleryImageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryImageId: pulumi.decodeOptionalInput(
        map['communityGalleryImageId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      sharedGalleryImageId: pulumi.decodeOptionalInput(
        map['sharedGalleryImageId'],
        pulumi.decodeString,
      ),
    );
  }
}
