// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image.dart';
import 'get_images_image_id.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  final List<GetImagesImageId>? imageIds,

  /// List of images returned. Each image contains:
  final List<GetImagesImage>? images,
  final String? region,

  /// AWS account ID associated with the public registry.
  final String? registryId,

  /// Name of the repository.
  final String? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageIds': ?switch (imageIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesImageId, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'images': ?switch (images) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImagesImage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageIds: pulumi.decodeOptional(
        map['imageIds'],
        (value) => pulumi.decodeObjectList(value, GetImagesImageId.fromMap),
      ),
      images: pulumi.decodeOptional(
        map['images'],
        (value) => pulumi.decodeObjectList(value, GetImagesImage.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
