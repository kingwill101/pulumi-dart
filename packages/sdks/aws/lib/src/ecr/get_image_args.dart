// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_get_image_get_image_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_image_get_image_args_doc}
class const GetImageArgs({
  /// Sha256 digest of the image manifest. At least one of `imageDigest`, `imageTag`, or `mostRecent` must be specified.
  final pulumi.Input<String?>? imageDigest,

  /// Tag associated with this image. At least one of `imageDigest`, `imageTag`, or `mostRecent` must be specified.
  final pulumi.Input<String?>? imageTag,

  /// Return the most recently pushed image. At least one of `imageDigest`, `imageTag`, or `mostRecent` must be specified.
  final pulumi.Input<bool?>? mostRecent,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Registry where the repository resides.
  final pulumi.Input<String?>? registryId,

  /// Name of the ECR Repository.
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageDigest': ?imageDigest,
      'imageTag': ?imageTag,
      'mostRecent': ?mostRecent,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      imageTag: pulumi.decodeOptionalInput(
        map['imageTag'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
