// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image_id.dart';

/// Result data returned by getImages.
class const GetImagesResult({
  /// List of image objects containing image digest and tags. Each object has the following attributes:
  final List<GetImagesImageId>? imageIds,
  final String? region,
  final String? registryId,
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
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
