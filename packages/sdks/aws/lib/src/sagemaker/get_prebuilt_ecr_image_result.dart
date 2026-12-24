// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPrebuiltEcrImage.
class const GetPrebuiltEcrImageResult({
  final String? dnsSuffix,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageTag,
  final String? region,

  /// Account ID containing the image. For example, `469771592824`.
  final String? registryId,

  /// Docker image URL. For example, `341280168497.dkr.ecr.ca-central-1.amazonaws.com/sagemaker-sparkml-serving:2.4`.
  final String? registryPath,
  final String? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsSuffix': ?dnsSuffix,
      'id': ?id,
      'imageTag': ?imageTag,
      'region': ?region,
      'registryId': ?registryId,
      'registryPath': ?registryPath,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsSuffix: pulumi.decodeOptional(map['dnsSuffix'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageTag: pulumi.decodeOptional(map['imageTag'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      registryPath: pulumi.decodeOptional(
        map['registryPath'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
