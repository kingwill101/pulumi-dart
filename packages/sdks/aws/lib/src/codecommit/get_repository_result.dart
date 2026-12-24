// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRepository.
class const GetRepositoryResult({
  /// ARN of the repository.
  final String? arn,

  /// URL to use for cloning the repository over HTTPS.
  final String? cloneUrlHttp,

  /// URL to use for cloning the repository over SSH.
  final String? cloneUrlSsh,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the encryption key.
  final String? kmsKeyId,
  final String? region,

  /// ID of the repository.
  final String? repositoryId,
  final String? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloneUrlHttp': ?cloneUrlHttp,
      'cloneUrlSsh': ?cloneUrlSsh,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'repositoryId': ?repositoryId,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cloneUrlHttp: pulumi.decodeOptional(
        map['cloneUrlHttp'],
        pulumi.decodeString,
      ),
      cloneUrlSsh: pulumi.decodeOptional(
        map['cloneUrlSsh'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
