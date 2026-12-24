// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImage({
  /// Media type of the artifact.
  required final pulumi.Input<String> artifactMediaType,

  /// Digest of the image manifest.
  required final pulumi.Input<String> imageDigest,

  /// Media type of the image manifest.
  required final pulumi.Input<String> imageManifestMediaType,
  required final pulumi.Input<String> imagePushedAt,
  required final pulumi.Input<int> imageSizeInBytes,
  required final pulumi.Input<List<String>> imageTags,

  /// AWS account ID associated with the public registry that contains the repository. If not specified, the default public registry is assumed.
  required final pulumi.Input<String> registryId,

  /// Name of the public repository.
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactMediaType': artifactMediaType,
      'imageDigest': imageDigest,
      'imageManifestMediaType': imageManifestMediaType,
      'imagePushedAt': imagePushedAt,
      'imageSizeInBytes': imageSizeInBytes,
      'imageTags': imageTags,
      'registryId': registryId,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactMediaType: pulumi.decodeInput(
        map['artifactMediaType'],
        pulumi.decodeString,
      ),
      imageDigest: pulumi.decodeInput(map['imageDigest'], pulumi.decodeString),
      imageManifestMediaType: pulumi.decodeInput(
        map['imageManifestMediaType'],
        pulumi.decodeString,
      ),
      imagePushedAt: pulumi.decodeInput(
        map['imagePushedAt'],
        pulumi.decodeString,
      ),
      imageSizeInBytes: pulumi.decodeInput(
        map['imageSizeInBytes'],
        pulumi.decodeInt,
      ),
      imageTags: pulumi.decodeInput(
        map['imageTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      registryId: pulumi.decodeInput(map['registryId'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
