// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maven_repository_config_response_artifactregistry_v1beta2.dart';

/// Result data returned by getRepository.
class const GetRepositoryArtifactregistryV1beta2Result({
  /// The time when the repository was created.
  final String? createTime,

  /// The user-provided description of the repository.
  final String? description,

  /// Optional. The format of packages that are stored in the repository.
  final String? format,

  /// The Cloud KMS resource name of the customer managed encryption key that's used to encrypt the contents of the Repository. Has the form: `projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key`. This value may not be changed after the Repository has been created.
  final String? kmsKeyName,

  /// Labels with user-defined metadata. This field may contain up to 64 entries. Label keys and values may be no longer than 63 characters. Label keys must begin with a lowercase letter and may only contain lowercase letters, numeric characters, underscores, and dashes.
  final Map<String, String>? labels,

  /// Maven repository config contains repository level configuration for the repositories of maven type.
  final MavenRepositoryConfigResponseArtifactregistryV1beta2? mavenConfig,

  /// The name of the repository, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  final String? name,

  /// If set, the repository satisfies physical zone separation.
  final bool? satisfiesPzs,

  /// The size, in bytes, of all artifact storage in this repository. Repositories that are generally available or in public preview use this to calculate storage costs.
  final String? sizeBytes,

  /// The time when the repository was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'format': ?format,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'mavenConfig': ?mavenConfig?.toMap(),
      'name': ?name,
      'satisfiesPzs': ?satisfiesPzs,
      'sizeBytes': ?sizeBytes,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mavenConfig: pulumi.decodeNullableObject(
        map['mavenConfig'],
        MavenRepositoryConfigResponseArtifactregistryV1beta2.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
