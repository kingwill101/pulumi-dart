// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageDigest,

  /// Date and time, expressed as a unix timestamp, at which the current image was pushed to the repository.
  final int? imagePushedAt,

  /// Size, in bytes, of the image in the repository.
  final int? imageSizeInBytes,
  final String? imageTag,

  /// List of tags associated with this image.
  final List<String>? imageTags,

  /// The URI for the specific image version specified by `imageTag` or `imageDigest`.
  final String? imageUri,
  final bool? mostRecent,
  final String? region,
  final String? registryId,
  final String? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'imageDigest': ?imageDigest,
      'imagePushedAt': ?imagePushedAt,
      'imageSizeInBytes': ?imageSizeInBytes,
      'imageTag': ?imageTag,
      'imageTags': ?imageTags,
      'imageUri': ?imageUri,
      'mostRecent': ?mostRecent,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageDigest: pulumi.decodeOptional(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      imagePushedAt: pulumi.decodeOptional(
        map['imagePushedAt'],
        pulumi.decodeInt,
      ),
      imageSizeInBytes: pulumi.decodeOptional(
        map['imageSizeInBytes'],
        pulumi.decodeInt,
      ),
      imageTag: pulumi.decodeOptional(map['imageTag'], pulumi.decodeString),
      imageTags: pulumi.decodeOptional(
        map['imageTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      imageUri: pulumi.decodeOptional(map['imageUri'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
